; Fire Fight -- bank $063, file $0C6000-$0C7FFF, CPU $A000-$BFFF
; code 5392 bytes, CPU data 1187, graphics 0, untouched 1956
.segment "BANK_063"

    .byte $06
B063_A001:
    .addr B063_A033             ; A001
    .addr B063_A0B6             ; A003
    .addr B063_A153             ; A005
    .addr B063_A171             ; A007
    .addr B063_A234             ; A009
    .addr B063_A2F6             ; A00B
    .addr B063_A39D             ; A00D
    .addr B063_A3AD             ; A00F
    .addr B063_A457             ; A011
    .addr B063_A7A3             ; A013
    .addr B063_A7DA             ; A015
    .addr B063_A811             ; A017
    .addr B063_A848             ; A019
    .addr B063_A87F             ; A01B
    .addr B063_A8B8             ; A01D
    .addr B063_A8EF             ; A01F
    .addr B063_A919             ; A021
    .addr B063_A9AC             ; A023
    .addr B063_A9DA             ; A025
    .addr B063_AA30             ; A027
    .addr B063_AAA8             ; A029
    .addr B063_AAFE             ; A02B
    .addr B063_AB52             ; A02D
    .addr B063_AC45             ; A02F
; data region $0C6031-$0C6032 (unused): entry 24 (word $AC77) of the object type table $A001 (EVTCVTFun reads it with Y = type*2): no object of type 24 ($18) is ever created: every write of SpawnType in banks 060-07F stores a constant $00-$17 (or $FF), InitObject ($EE19) copies SpawnType into EVTType, and nothing else writes EVTType
    .addr B063_AC77             ; A031
B063_A033:
    .addr B063_A035             ; A033
B063_A035:
    .addr B063_A037             ; A035
B063_A037:
    .addr B063_A03D             ; A037
    .addr B063_A06A             ; A039
    .addr B063_A092             ; A03B
B063_A03D:
    .addr B063_A046             ; A03D
    .byte $80,$01,$00,$00,$00,$00,$00
B063_A046:
    LDA #$50                    ; A046
    STA ObjAccelYFrac,X         ; A048
    LDA #$00                    ; A04B
    STA ObjAccelYLo,X           ; A04D
    STA ObjAccelYHi,X           ; A050
    LDA ObjYLo,X                ; A053
    CMP #$68                    ; A056
    BCC B063_A069               ; A058
    LDA #$01                    ; A05A
    STA ObjAction,X             ; A05C
    LDA ObjConvert,X            ; A05F
    AND #$8F                    ; A062
    ORA #$80                    ; A064
    STA ObjConvert,X            ; A066
B063_A069:
    RTS                         ; A069
B063_A06A:
; data region $0C606A-$0C606A (table): bank 063 $A06A: low byte of the handler word $A073 at +0 of action record $A06A (object type 0, group 0, set 0, action 1: entry 1 of action list $A037), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A06B at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A073 runs), so this byte is really read; it is also the discarded read after the RTS at $A069, which is why its own flag proves nothing
    .addr B063_A073             ; A06A
    .byte $40,$01,$00,$00,$00,$00,$00
B063_A073:
    LDA #$68                    ; A073
    STA ObjYLo,X                ; A075
    JSR CheckAnimLastTick       ; A078
    BNE B063_A091               ; A07B
    LDA #$FF                    ; A07D
    STA Type0AnimDone           ; A07F
    LDA #$02                    ; A082
    STA ObjAction,X             ; A084
    LDA ObjConvert,X            ; A087
    AND #$8F                    ; A08A
    ORA #$80                    ; A08C
    STA ObjConvert,X            ; A08E
B063_A091:
    RTS                         ; A091
B063_A092:
; data region $0C6092-$0C6092 (table): bank 063 $A092: low byte of the handler word $A09B at +0 of action record $A092 (object type 0, group 0, set 0, action 2: entry 2 of action list $A037), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A093 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A09B runs), so this byte is really read; it is also the discarded read after the RTS at $A091, which is why its own flag proves nothing
    .addr B063_A09B             ; A092
    .byte $08,$01,$00,$00,$00,$00,$00
B063_A09B:
    LDA #$B0                    ; A09B
    STA ObjAccelXFrac,X         ; A09D
    LDA #$FF                    ; A0A0
    STA ObjAccelXLo,X           ; A0A2
    STA ObjAccelXHi,X           ; A0A5
    LDA ObjXLo,X                ; A0A8
    CMP #$E0                    ; A0AB
    BCC B063_A0B5               ; A0AD
    JSR ClearObject             ; A0AF
    JSR SpawnType02             ; A0B2
B063_A0B5:
    RTS                         ; A0B5
B063_A0B6:
; data region $0C60B6-$0C60B6 (table): bank 063 $A0B6: low byte of entry 0 (word $A0B8, the set list) of the group list $A0B6 of object type 1 (type table $A001 entry 1), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A0B7 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A0B5, so its own flag proves nothing
    .addr B063_A0B8             ; A0B6
B063_A0B8:
    .addr B063_A0BA             ; A0B8
B063_A0BA:
    .addr B063_A0C0             ; A0BA
    .addr B063_A0F9             ; A0BC
    .addr B063_A128             ; A0BE
B063_A0C0:
    .addr B063_A0D2             ; A0C0
    .byte $80,$0A,$00,$00,$00,$00,$84,$85,$86,$87,$88,$89,$8A,$8B,$8C,$8D
B063_A0D2:
    JSR SetObjectFixedFrame     ; A0D2
    LDA #$B0                    ; A0D5
    STA ObjAccelYFrac,X         ; A0D7
    LDA #$FF                    ; A0DA
    STA ObjAccelYLo,X           ; A0DC
    STA ObjAccelYHi,X           ; A0DF
    LDA ObjYLo,X                ; A0E2
    CMP #$88                    ; A0E5
    BCS B063_A0F8               ; A0E7
    LDA #$01                    ; A0E9
    STA ObjAction,X             ; A0EB
    LDA ObjConvert,X            ; A0EE
    AND #$8F                    ; A0F1
    ORA #$80                    ; A0F3
    STA ObjConvert,X            ; A0F5
B063_A0F8:
    RTS                         ; A0F8
B063_A0F9:
; data region $0C60F9-$0C60F9 (table): bank 063 $A0F9: low byte of the handler word $A10B at +0 of action record $A0F9 (object type 1, group 0, set 0, action 1: entry 1 of action list $A0BA), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A0FA at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A10B runs), so this byte is really read; it is also the discarded read after the RTS at $A0F8, which is why its own flag proves nothing
    .addr B063_A10B             ; A0F9
    .byte $40,$01,$00,$00,$00,$00
B063_A101:
    .addr $8584                 ; A101
    .addr $8786                 ; A103
    .addr $8988                 ; A105
    .addr $8B8A                 ; A107
    .addr $8D8C                 ; A109
B063_A10B:
    JSR SetObjectFixedFrame     ; A10B
    LDA #$88                    ; A10E
    STA ObjYLo,X                ; A110
    LDA Type0AnimDone           ; A113
    BEQ B063_A127               ; A116
    LDA #$02                    ; A118
    STA ObjAction,X             ; A11A
    LDA ObjConvert,X            ; A11D
    AND #$8F                    ; A120
    ORA #$80                    ; A122
    STA ObjConvert,X            ; A124
B063_A127:
    RTS                         ; A127
B063_A128:
; data region $0C6128-$0C6128 (table): bank 063 $A128: low byte of the handler word $A13A at +0 of action record $A128 (object type 1, group 0, set 0, action 2: entry 2 of action list $A0BA), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A129 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A13A runs), so this byte is really read; it is also the discarded read after the RTS at $A127, which is why its own flag proves nothing
    .addr B063_A13A             ; A128
    .byte $80,$0A,$00,$00,$00,$00,$84,$85,$86,$87,$88,$89,$8A,$8B,$8C,$8D
B063_A13A:
    JSR SetObjectFixedFrame     ; A13A
    LDA #$50                    ; A13D
    STA ObjAccelXFrac,X         ; A13F
    LDA #$00                    ; A142
    STA ObjAccelXLo,X           ; A144
    STA ObjAccelXHi,X           ; A147
    LDA ObjXHi,X                ; A14A
    BEQ B063_A152               ; A14D
    JSR ClearObject             ; A14F
B063_A152:
    RTS                         ; A152
B063_A153:
; data region $0C6153-$0C6153 (table): bank 063 $A153: low byte of entry 0 (word $A155, the set list) of the group list $A153 of object type 2 (type table $A001 entry 2), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A154 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A152, so its own flag proves nothing
    .addr B063_A155             ; A153
B063_A155:
    .addr B063_A157             ; A155
B063_A157:
    .addr B063_A159             ; A157
B063_A159:
    .addr B063_A163             ; A159
    .byte $10,$02,$00,$00,$00,$FE,$01,$02
B063_A163:
    LDA ObjXHi,X                ; A163
    BEQ B063_A170               ; A166
    JSR ClearObject             ; A168
    LDA #$46                    ; A16B
    JSR SetStateMajor           ; A16D
B063_A170:
    RTS                         ; A170
B063_A171:
; data region $0C6171-$0C6171 (table): bank 063 $A171: low byte of entry 0 (word $A173, the set list) of the group list $A171 of object type 3 (type table $A001 entry 3), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A172 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A170, so its own flag proves nothing
    .addr B063_A173             ; A171
B063_A173:
    .addr B063_A175             ; A173
B063_A175:
    .addr B063_A183             ; A175
    .addr B063_A194             ; A177
    .addr B063_A1A8             ; A179
    .addr B063_A1D6             ; A17B
    .addr B063_A1E4             ; A17D
    .addr B063_A1F8             ; A17F
; data region $0C6181-$0C6182 (unused): entry 6 (word $A226) of the action list $A175 of object type 3 (the player): type 3 is spawned with action 0 ($A1D4) and its actions are set only to 1 ($A1C8), 2 or 5 (CheckType3Hit $B9BC, CheckType0EHit $B413) and 4 ($A218); the other ObjAction writes are for other types (type 5 $B071, type 7 $AFC4/$AFE8, +12 for carried and window objects $B141/$B1AD)
    .addr B063_A226             ; A181
B063_A183:
    .addr B063_A18D             ; A183
    .byte $10,$02,$00,$00,$00,$00,$05,$06
B063_A18D:
    STX PadObjSlot              ; A18D
    JSR MoveObjectByPad         ; A190
    RTS                         ; A193
B063_A194:
; data region $0C6194-$0C6194 (table): bank 063 $A194: low byte of the handler word $A19E at +0 of action record $A194 (object type 3, group 0, set 0, action 1: entry 1 of action list $A175), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A195 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A19E runs), so this byte is really read; it is also the discarded read after the RTS at $A193, which is why its own flag proves nothing
    .addr B063_A19E             ; A194
    .byte $10,$02,$00,$00,$00,$00,$05,$06
B063_A19E:
    STX PadObjSlot              ; A19E
    JSR MoveObjectByPad         ; A1A1
    JSR CheckType3Hit           ; A1A4
    RTS                         ; A1A7
B063_A1A8:
; data region $0C61A8-$0C61A8 (table): bank 063 $A1A8: low byte of the handler word $A1B8 at +0 of action record $A1A8 (object type 3, group 0, set 0, action 2: entry 2 of action list $A175), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A1A9 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A1B8 runs), so this byte is really read; it is also the discarded read after the RTS at $A1A7, which is why its own flag proves nothing
    .addr B063_A1B8             ; A1A8
    .byte $08,$08,$00,$00,$00,$00,$07,$05,$08,$05,$07,$05,$08,$05
B063_A1B8:
    STX PadObjSlot              ; A1B8
    JSR MoveObjectByPad         ; A1BB
    JSR CheckType3Hit           ; A1BE
    JSR CheckAnimLastTick       ; A1C1
    BNE B063_A1D5               ; A1C4
    LDA #$01                    ; A1C6
    STA ObjAction,X             ; A1C8
    LDA ObjConvert,X            ; A1CB
    AND #$8F                    ; A1CE
    ORA #$A0                    ; A1D0
    STA ObjConvert,X            ; A1D2
B063_A1D5:
    RTS                         ; A1D5
B063_A1D6:
; data region $0C61D6-$0C61D6 (unused): bank 063 $A1D6: first byte (low byte of the handler word $A1E0) of the action-3 record $A1D6 of object type 3, whose other bytes are noted at $A1D7: the record is named only by entry 3 (word at $A17B) of type 3's action list $A175, and a type-3 object only ever has actions 0, 1, 2, 4 and 5 (the ObjAction stores are listed in the note at $A181), so EVTCVTFun ($EA4C) never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $A1D6 anywhere else and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $A1D5
    .addr B063_A1E0             ; A1D6
    .byte $10,$02,$00,$00,$00,$00,$01,$02
B063_A1E0:
    .byte $8E,$B0,$05,$60
B063_A1E4:
    .addr B063_A1EE             ; A1E4
    .byte $10,$02,$00,$00,$00,$00,$09,$0A
B063_A1EE:
    STX PadObjSlot              ; A1EE
    JSR MoveObjectByPad         ; A1F1
    JSR CheckType3Hit           ; A1F4
    RTS                         ; A1F7
B063_A1F8:
; data region $0C61F8-$0C61F8 (table): bank 063 $A1F8: low byte of the handler word $A208 at +0 of action record $A1F8 (object type 3, group 0, set 0, action 5: entry 5 of action list $A175), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A1F9 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A208 runs), so this byte is really read; it is also the discarded read after the RTS at $A1F7, which is why its own flag proves nothing
    .addr B063_A208             ; A1F8
    .byte $08,$08,$00,$00,$00,$00,$0B,$09,$0C,$09,$0B,$09,$0C,$09
B063_A208:
    STX PadObjSlot              ; A208
    JSR MoveObjectByPad         ; A20B
    JSR CheckType3Hit           ; A20E
    JSR CheckAnimLastTick       ; A211
    BNE B063_A225               ; A214
    LDA #$04                    ; A216
    STA ObjAction,X             ; A218
    LDA ObjConvert,X            ; A21B
    AND #$8F                    ; A21E
    ORA #$A0                    ; A220
    STA ObjConvert,X            ; A222
B063_A225:
    RTS                         ; A225
B063_A226:
; data region $0C6226-$0C6226 (unused): bank 063 $A226: first byte (low byte of the handler word $A230) of the action-6 record $A226 of object type 3, whose other bytes are noted at $A227: the record is named only by entry 6 (word at $A181, noted as unused) of type 3's action list $A175, and a type-3 object only ever has actions 0, 1, 2, 4 and 5 (see the note at $A181), so EVTCVTFun ($EA4C) never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $A226 anywhere else and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $A225
    .addr B063_A230             ; A226
    .byte $10,$02,$00,$00,$00,$00,$09,$0A
B063_A230:
    .byte $8E,$B0,$05,$60
B063_A234:
    .addr B063_A236             ; A234
B063_A236:
    .addr B063_A238             ; A236
B063_A238:
    .addr B063_A240             ; A238
    .addr B063_A2BC             ; A23A
    .addr B063_A2D6             ; A23C
; data region $0C623E-$0C623F (unused): entry 3 (word $A2E9) of the action list $A238 of object type 4: type 4 is spawned with action 0 ($A206) and set only to 1 and 2 ($A29C, $A2AE); no other ObjAction write gives a type-4 object action 3
    .addr B063_A2E9             ; A23E
B063_A240:
    .addr B063_A249             ; A240
    .byte $80,$01,$00,$00,$00,$00,$0D
B063_A249:
    STX BouncerSlot             ; A249
    LDY PadObjSlot              ; A24C
    LDA ObjXLo,Y                ; A24F
    STA ObjXLo,X                ; A252
    LDA ObjXHi,Y                ; A255
    STA ObjXHi,X                ; A258
    LDA ObjYLo,Y                ; A25B
    SEC                         ; A25E
    SBC #$08                    ; A25F
    STA ObjYLo,X                ; A261
    LDA ObjYHi,Y                ; A264
    STA ObjYHi,X                ; A267
    LDA #$00                    ; A26A
    STA BouncerLost             ; A26C
    STA Unused0583              ; A26F
    LDA PadHeld                 ; A272
    AND #$80                    ; A274
    BEQ B063_A2BB               ; A276
    LDA #$00                    ; A278
    STA BouncerHitWindow        ; A27A
    STA CarriedObject           ; A27D
    STA Unused0674              ; A280
    LDA #$08                    ; A283
    STA $00                     ; A285
    JSR RandomBelow             ; A287
    JSR SetObjectSpeedFromTableX2; A28A
    LDA #$00                    ; A28D
    STA ObjAccelYHi,X           ; A28F
    STA ObjAccelYLo,X           ; A292
    LDA #$02                    ; A295
    STA ObjAccelYFrac,X         ; A297
    LDA #$01                    ; A29A
    STA ObjAction,X             ; A29C
    LDA ObjConvert,X            ; A29F
    AND #$8F                    ; A2A2
    ORA #$A0                    ; A2A4
    STA ObjConvert,X            ; A2A6
    LDY PadObjSlot              ; A2A9
    LDA #$02                    ; A2AC
    STA ObjAction,Y             ; A2AE
    LDA ObjConvert,Y            ; A2B1
    AND #$8F                    ; A2B4
    ORA #$A0                    ; A2B6
    STA ObjConvert,Y            ; A2B8
B063_A2BB:
    RTS                         ; A2BB
B063_A2BC:
; data region $0C62BC-$0C62BC (table): bank 063 $A2BC: low byte of the handler word $A2C6 at +0 of action record $A2BC (object type 4, group 0, set 0, action 1: entry 1 of action list $A238), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A2BD at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A2C6 runs), so this byte is really read; it is also the discarded read after the RTS at $A2BB, which is why its own flag proves nothing
    .addr B063_A2C6             ; A2BC
    .byte $10,$02,$00,$00,$00,$00,$0D,$0E
B063_A2C6:
    STX BouncerSlot             ; A2C6
    JSR ApplyGravityEvery3rdFrame; A2C9
    JSR BounceObjectAtEdges     ; A2CC
    JSR EmptyBouncerStep        ; A2CF
    JSR CheckBouncerFell        ; A2D2
    RTS                         ; A2D5
B063_A2D6:
; data region $0C62D6-$0C62D6 (table): bank 063 $A2D6: low byte of the handler word $A2DF at +0 of action record $A2D6 (object type 4, group 0, set 0, action 2: entry 2 of action list $A238), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A2D7 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A2DF runs), so this byte is really read; it is also the discarded read after the RTS at $A2D5, which is why its own flag proves nothing
    .addr B063_A2DF             ; A2D6
    .byte $10,$01,$00,$00,$00,$00,$0F
B063_A2DF:
    STX BouncerSlot             ; A2DF
    JSR SwayObjectEvery64Frames ; A2E2
    JSR RestartStageWhenAboveA0 ; A2E5
    RTS                         ; A2E8
B063_A2E9:
; data region $0C62E9-$0C62E9 (unused): bank 063 $A2E9: first byte (low byte of the handler word $A2F2) of the action-3 record $A2E9 of object type 4, whose other bytes are noted at $A2EA: the record is named only by entry 3 (word at $A23E, noted as unused) of type 4's action list $A238, and a type-4 object is spawned with action 0 and set only to 1 and 2 (see the note at $A23E), so EVTCVTFun ($EA4C) never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $A2E9 anywhere else and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $A2E8
    .addr B063_A2F2             ; A2E9
    .byte $80,$01,$00,$00,$00,$00,$0D
B063_A2F2:
    .byte $8E,$B1,$05,$60
B063_A2F6:
    .addr B063_A2F8             ; A2F6
B063_A2F8:
    .addr B063_A2FA             ; A2F8
B063_A2FA:
    .addr B063_A302             ; A2FA
    .addr B063_A317             ; A2FC
    .addr B063_A32C             ; A2FE
    .addr B063_A341             ; A300
B063_A302:
    .addr B063_A30D             ; A302
    .byte $10,$03,$00,$00,$00,$00,$28,$29,$2A
B063_A30D:
    JSR PlaceObjectAtWindow     ; A30D
    JSR CheckType5Hit           ; A310
    JSR CountType5Action0       ; A313
    RTS                         ; A316
B063_A317:
; data region $0C6317-$0C6317 (table): bank 063 $A317: low byte of the handler word $A322 at +0 of action record $A317 (object type 5, group 0, set 0, action 1: entry 1 of action list $A2FA), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A318 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A322 runs), so this byte is really read; it is also the discarded read after the RTS at $A316, which is why its own flag proves nothing
    .addr B063_A322             ; A317
    .byte $10,$03,$00,$00,$00,$00,$2B,$2C,$2D
B063_A322:
    JSR PlaceObjectAtWindow     ; A322
    JSR CheckType5Hit           ; A325
    JSR CountType5Action1       ; A328
    RTS                         ; A32B
B063_A32C:
; data region $0C632C-$0C632C (table): bank 063 $A32C: low byte of the handler word $A337 at +0 of action record $A32C (object type 5, group 0, set 0, action 2: entry 2 of action list $A2FA), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A32D at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A337 runs), so this byte is really read; it is also the discarded read after the RTS at $A32B, which is why its own flag proves nothing
    .addr B063_A337             ; A32C
    .byte $10,$03,$00,$00,$00,$00,$2E,$2F,$30
B063_A337:
    JSR PlaceObjectAtWindow     ; A337
    JSR CheckType5Hit           ; A33A
    JSR CountType5Action2       ; A33D
    RTS                         ; A340
B063_A341:
; data region $0C6341-$0C6341 (table): bank 063 $A341: low byte of the handler word $A34B at +0 of action record $A341 (object type 5, group 0, set 0, action 3: entry 3 of action list $A2FA), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A342 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A34B runs), so this byte is really read; it is also the discarded read after the RTS at $A340, which is why its own flag proves nothing
    .addr B063_A34B             ; A341
    .byte $10,$02,$00,$00,$00,$00,$27,$27
B063_A34B:
    JSR PlaceObjectAtWindow     ; A34B
    JSR CheckAnimLastTick       ; A34E
    BNE B063_A39C               ; A351
    JSR SpawnRandomItemAtObject ; A353
    LDY ObjInitByte15,X         ; A356
    LDA WindowRecords,Y         ; A359
    CMP #$01                    ; A35C
    BEQ B063_A38E               ; A35E
    CMP #$02                    ; A360
    BEQ B063_A379               ; A362
    LDA #$02                    ; A364
    STA WindowRecords,Y         ; A366
    LDA #$01                    ; A369
    STA ObjAction,X             ; A36B
    LDA ObjConvert,X            ; A36E
    AND #$8F                    ; A371
    ORA #$80                    ; A373
    STA ObjConvert,X            ; A375
    RTS                         ; A378
B063_A379:
    LDA #$01                    ; A379
    STA WindowRecords,Y         ; A37B
    LDA #$00                    ; A37E
    STA ObjAction,X             ; A380
    LDA ObjConvert,X            ; A383
    AND #$8F                    ; A386
    ORA #$80                    ; A388
    STA ObjConvert,X            ; A38A
    RTS                         ; A38D
B063_A38E:
    LDA #$00                    ; A38E
    STA WindowRecords,Y         ; A390
    JSR ClearObject             ; A393
    JSR EndStageIfNoState1to3Windows; A396
    BEQ B063_A39C               ; A399
    RTS                         ; A39B
B063_A39C:
    RTS                         ; A39C
B063_A39D:
; data region $0C639D-$0C639D (table): bank 063 $A39D: low byte of entry 0 (word $A39F, the set list) of the group list $A39D of object type 6 (type table $A001 entry 6), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A39E at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A39C, so its own flag proves nothing
    .addr B063_A39F             ; A39D
B063_A39F:
    .addr B063_A3A1             ; A39F
B063_A3A1:
    .addr B063_A3A3             ; A3A1
B063_A3A3:
    .addr B063_A3AC             ; A3A3
    .byte $80,$01,$00,$00,$00,$00,$10
B063_A3AC:
    RTS                         ; A3AC
B063_A3AD:
; data region $0C63AD-$0C63AD (table): bank 063 $A3AD: low byte of entry 0 (word $A3AF, the set list) of the group list $A3AD of object type 7 (type table $A001 entry 7), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A3AE at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A3AC, so its own flag proves nothing
    .addr B063_A3AF             ; A3AD
B063_A3AF:
    .addr B063_A3B1             ; A3AF
B063_A3B1:
    .addr B063_A3BD             ; A3B1
    .addr B063_A3DB             ; A3B3
    .addr B063_A3F9             ; A3B5
    .addr B063_A417             ; A3B7
    .addr B063_A435             ; A3B9
    .addr B063_A446             ; A3BB
B063_A3BD:
    .addr B063_A3C7             ; A3BD
    .byte $10,$02,$C0,$FF,$40,$00,$17,$18
B063_A3C7:
    JSR CheckType7Hit           ; A3C7
    JSR CheckObjectInArea       ; A3CA
    BNE B063_A3DA               ; A3CD
    DEC Type7TurnTimer          ; A3CF
    LDA Type7TurnTimer          ; A3D2
    BNE B063_A3DA               ; A3D5
    JSR FlipActionBit0          ; A3D7
B063_A3DA:
    RTS                         ; A3DA
B063_A3DB:
; data region $0C63DB-$0C63DB (table): bank 063 $A3DB: low byte of the handler word $A3E5 at +0 of action record $A3DB (object type 7, group 0, set 0, action 1: entry 1 of action list $A3B1), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A3DC at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A3E5 runs), so this byte is really read; it is also the discarded read after the RTS at $A3DA, which is why its own flag proves nothing
    .addr B063_A3E5             ; A3DB
    .byte $10,$02,$40,$00,$40,$00,$17,$18
B063_A3E5:
    JSR CheckType7Hit           ; A3E5
    JSR CheckObjectInArea       ; A3E8
    BNE B063_A3F8               ; A3EB
    DEC Type7TurnTimer          ; A3ED
    LDA Type7TurnTimer          ; A3F0
    BNE B063_A3F8               ; A3F3
    JSR FlipActionBit0          ; A3F5
B063_A3F8:
    RTS                         ; A3F8
B063_A3F9:
; data region $0C63F9-$0C63F9 (table): bank 063 $A3F9: low byte of the handler word $A403 at +0 of action record $A3F9 (object type 7, group 0, set 0, action 2: entry 2 of action list $A3B1), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A3FA at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A403 runs), so this byte is really read; it is also the discarded read after the RTS at $A3F8, which is why its own flag proves nothing
    .addr B063_A403             ; A3F9
    .byte $10,$02,$C0,$FF,$C0,$FF,$19,$1A
B063_A403:
    JSR CheckType7Hit           ; A403
    JSR CheckObjectInArea       ; A406
    BNE B063_A416               ; A409
    DEC Type7TurnTimer          ; A40B
    LDA Type7TurnTimer          ; A40E
    BNE B063_A416               ; A411
    JSR FlipActionBit0          ; A413
B063_A416:
    RTS                         ; A416
B063_A417:
; data region $0C6417-$0C6417 (table): bank 063 $A417: low byte of the handler word $A421 at +0 of action record $A417 (object type 7, group 0, set 0, action 3: entry 3 of action list $A3B1), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A418 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A421 runs), so this byte is really read; it is also the discarded read after the RTS at $A416, which is why its own flag proves nothing
    .addr B063_A421             ; A417
    .byte $10,$02,$40,$00,$C0,$FF,$19,$1A
B063_A421:
    JSR CheckType7Hit           ; A421
    JSR CheckObjectInArea       ; A424
    BNE B063_A434               ; A427
    DEC Type7TurnTimer          ; A429
    LDA Type7TurnTimer          ; A42C
    BNE B063_A434               ; A42F
    JSR FlipActionBit0          ; A431
B063_A434:
    RTS                         ; A434
B063_A435:
; data region $0C6435-$0C6435 (table): bank 063 $A435: low byte of the handler word $A43F at +0 of action record $A435 (object type 7, group 0, set 0, action 4: entry 4 of action list $A3B1), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A436 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A43F runs), so this byte is really read; it is also the discarded read after the RTS at $A434, which is why its own flag proves nothing
    .addr B063_A43F             ; A435
    .byte $10,$02,$00,$00,$80,$FE,$21,$22
B063_A43F:
    JSR CheckType7Hit           ; A43F
    JSR RestartType7FromSide    ; A442
    RTS                         ; A445
B063_A446:
; data region $0C6446-$0C6446 (table): bank 063 $A446: low byte of the handler word $A450 at +0 of action record $A446 (object type 7, group 0, set 0, action 5: entry 5 of action list $A3B1), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A447 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A450 runs), so this byte is really read; it is also the discarded read after the RTS at $A445, which is why its own flag proves nothing
    .addr B063_A450             ; A446
    .byte $10,$02,$00,$00,$80,$01,$21,$22
B063_A450:
    JSR CheckType7Hit           ; A450
    JSR RestartType7FromSide    ; A453
    RTS                         ; A456
B063_A457:
; data region $0C6457-$0C6457 (table): bank 063 $A457: low byte of entry 0 (word $A459, the set list) of the group list $A457 of object type 8 (type table $A001 entry 8), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A458 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A456, so its own flag proves nothing
    .addr B063_A459             ; A457
B063_A459:
    .addr B063_A45B             ; A459
B063_A45B:
    .addr B063_A4A3             ; A45B
    .addr B063_A4BE             ; A45D
    .addr B063_A4D9             ; A45F
    .addr B063_A4F4             ; A461
    .addr B063_A50F             ; A463
    .addr B063_A52A             ; A465
    .addr B063_A545             ; A467
    .addr B063_A560             ; A469
    .addr B063_A57B             ; A46B
    .addr B063_A596             ; A46D
    .addr B063_A5B1             ; A46F
    .addr B063_A5CC             ; A471
    .addr B063_A5E7             ; A473
    .addr B063_A5FE             ; A475
    .addr B063_A615             ; A477
    .addr B063_A62C             ; A479
    .addr B063_A643             ; A47B
    .addr B063_A65A             ; A47D
    .addr B063_A671             ; A47F
    .addr B063_A688             ; A481
    .addr B063_A69F             ; A483
    .addr B063_A6B6             ; A485
    .addr B063_A6CD             ; A487
    .addr B063_A6E4             ; A489
    .addr B063_A6FB             ; A48B
    .addr B063_A709             ; A48D
    .addr B063_A717             ; A48F
    .addr B063_A725             ; A491
    .addr B063_A733             ; A493
    .addr B063_A741             ; A495
    .addr B063_A74F             ; A497
    .addr B063_A75D             ; A499
    .addr B063_A76B             ; A49B
    .addr B063_A779             ; A49D
    .addr B063_A787             ; A49F
    .addr B063_A795             ; A4A1
B063_A4A3:
    .addr B063_A4AC             ; A4A3
    .byte $20,$01,$00,$00,$00,$00,$35
B063_A4AC:
    JSR PlaceObjectAtWindow     ; A4AC
    JSR RetryWindowToggleA      ; A4AF
    JSR CheckAnimLastTick       ; A4B2
    BNE B063_A4BA               ; A4B5
    JSR StartWindowToggleA      ; A4B7
B063_A4BA:
    JSR CheckType8Hit           ; A4BA
    RTS                         ; A4BD
B063_A4BE:
; data region $0C64BE-$0C64BE (table): bank 063 $A4BE: low byte of the handler word $A4C7 at +0 of action record $A4BE (object type 8, group 0, set 0, action 1: entry 1 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A4BF at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A4C7 runs), so this byte is really read; it is also the discarded read after the RTS at $A4BD, which is why its own flag proves nothing
    .addr B063_A4C7             ; A4BE
    .byte $11,$01,$00,$00,$00,$00,$39
B063_A4C7:
    JSR PlaceObjectAtWindow     ; A4C7
    JSR RetryWindowToggleB      ; A4CA
    JSR CheckAnimLastTick       ; A4CD
    BNE B063_A4D5               ; A4D0
    JSR StartWindowToggleB      ; A4D2
B063_A4D5:
    JSR CheckType8Hit           ; A4D5
    RTS                         ; A4D8
B063_A4D9:
; data region $0C64D9-$0C64D9 (table): bank 063 $A4D9: low byte of the handler word $A4E2 at +0 of action record $A4D9 (object type 8, group 0, set 0, action 2: entry 2 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A4DA at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A4E2 runs), so this byte is really read; it is also the discarded read after the RTS at $A4D8, which is why its own flag proves nothing
    .addr B063_A4E2             ; A4D9
    .byte $1A,$01,$00,$00,$00,$00,$3D
B063_A4E2:
    JSR PlaceObjectAtWindow     ; A4E2
    JSR RetryWindowToggleC      ; A4E5
    JSR CheckAnimLastTick       ; A4E8
    BNE B063_A4F0               ; A4EB
    JSR StartWindowToggleC      ; A4ED
B063_A4F0:
    JSR CheckType8Hit           ; A4F0
    RTS                         ; A4F3
B063_A4F4:
; data region $0C64F4-$0C64F4 (table): bank 063 $A4F4: low byte of the handler word $A4FD at +0 of action record $A4F4 (object type 8, group 0, set 0, action 3: entry 3 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A4F5 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A4FD runs), so this byte is really read; it is also the discarded read after the RTS at $A4F3, which is why its own flag proves nothing
    .addr B063_A4FD             ; A4F4
    .byte $33,$01,$00,$00,$00,$00,$41
B063_A4FD:
    JSR PlaceObjectAtWindow     ; A4FD
    JSR RetryWindowToggleA      ; A500
    JSR CheckAnimLastTick       ; A503
    BNE B063_A50B               ; A506
    JSR StartWindowToggleA      ; A508
B063_A50B:
    JSR CheckType8Hit           ; A50B
    RTS                         ; A50E
B063_A50F:
; data region $0C650F-$0C650F (table): bank 063 $A50F: low byte of the handler word $A518 at +0 of action record $A50F (object type 8, group 0, set 0, action 4: entry 4 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A510 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A518 runs), so this byte is really read; it is also the discarded read after the RTS at $A50E, which is why its own flag proves nothing
    .addr B063_A518             ; A50F
    .byte $24,$01,$00,$00,$00,$00,$45
B063_A518:
    JSR PlaceObjectAtWindow     ; A518
    JSR RetryWindowToggleB      ; A51B
    JSR CheckAnimLastTick       ; A51E
    BNE B063_A526               ; A521
    JSR StartWindowToggleB      ; A523
B063_A526:
    JSR CheckType8Hit           ; A526
    RTS                         ; A529
B063_A52A:
; data region $0C652A-$0C652A (table): bank 063 $A52A: low byte of the handler word $A533 at +0 of action record $A52A (object type 8, group 0, set 0, action 5: entry 5 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A52B at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A533 runs), so this byte is really read; it is also the discarded read after the RTS at $A529, which is why its own flag proves nothing
    .addr B063_A533             ; A52A
    .byte $1F,$01,$00,$00,$00,$00,$49
B063_A533:
    JSR PlaceObjectAtWindow     ; A533
    JSR RetryWindowToggleC      ; A536
    JSR CheckAnimLastTick       ; A539
    BNE B063_A541               ; A53C
    JSR StartWindowToggleC      ; A53E
B063_A541:
    JSR CheckType8Hit           ; A541
    RTS                         ; A544
B063_A545:
; data region $0C6545-$0C6545 (table): bank 063 $A545: low byte of the handler word $A54E at +0 of action record $A545 (object type 8, group 0, set 0, action 6: entry 6 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A546 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A54E runs), so this byte is really read; it is also the discarded read after the RTS at $A544, which is why its own flag proves nothing
    .addr B063_A54E             ; A545
    .byte $26,$01,$00,$00,$00,$00,$4D
B063_A54E:
    JSR PlaceObjectAtWindow     ; A54E
    JSR RetryWindowToggleA      ; A551
    JSR CheckAnimLastTick       ; A554
    BNE B063_A55C               ; A557
    JSR StartWindowToggleA      ; A559
B063_A55C:
    JSR CheckType8Hit           ; A55C
    RTS                         ; A55F
B063_A560:
; data region $0C6560-$0C6560 (table): bank 063 $A560: low byte of the handler word $A569 at +0 of action record $A560 (object type 8, group 0, set 0, action 7: entry 7 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A561 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A569 runs), so this byte is really read; it is also the discarded read after the RTS at $A55F, which is why its own flag proves nothing
    .addr B063_A569             ; A560
    .byte $11,$01,$00,$00,$00,$00,$51
B063_A569:
    JSR PlaceObjectAtWindow     ; A569
    JSR RetryWindowToggleB      ; A56C
    JSR CheckAnimLastTick       ; A56F
    BNE B063_A577               ; A572
    JSR StartWindowToggleB      ; A574
B063_A577:
    JSR CheckType8Hit           ; A577
    RTS                         ; A57A
B063_A57B:
; data region $0C657B-$0C657B (table): bank 063 $A57B: low byte of the handler word $A584 at +0 of action record $A57B (object type 8, group 0, set 0, action 8: entry 8 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A57C at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A584 runs), so this byte is really read; it is also the discarded read after the RTS at $A57A, which is why its own flag proves nothing
    .addr B063_A584             ; A57B
    .byte $12,$01,$00,$00,$00,$00,$55
B063_A584:
    JSR PlaceObjectAtWindow     ; A584
    JSR RetryWindowToggleC      ; A587
    JSR CheckAnimLastTick       ; A58A
    BNE B063_A592               ; A58D
    JSR StartWindowToggleC      ; A58F
B063_A592:
    JSR CheckType8Hit           ; A592
    RTS                         ; A595
B063_A596:
; data region $0C6596-$0C6596 (table): bank 063 $A596: low byte of the handler word $A59F at +0 of action record $A596 (object type 8, group 0, set 0, action 9: entry 9 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A597 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A59F runs), so this byte is really read; it is also the discarded read after the RTS at $A595, which is why its own flag proves nothing
    .addr B063_A59F             ; A596
    .byte $28,$01,$00,$00,$00,$00,$59
B063_A59F:
    JSR PlaceObjectAtWindow     ; A59F
    JSR RetryWindowToggleA      ; A5A2
    JSR CheckAnimLastTick       ; A5A5
    BNE B063_A5AD               ; A5A8
    JSR StartWindowToggleA      ; A5AA
B063_A5AD:
    JSR CheckType8Hit           ; A5AD
    RTS                         ; A5B0
B063_A5B1:
; data region $0C65B1-$0C65B1 (table): bank 063 $A5B1: low byte of the handler word $A5BA at +0 of action record $A5B1 (object type 8, group 0, set 0, action 10: entry 10 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A5B2 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A5BA runs), so this byte is really read; it is also the discarded read after the RTS at $A5B0, which is why its own flag proves nothing
    .addr B063_A5BA             ; A5B1
    .byte $10,$01,$00,$00,$00,$00,$5D
B063_A5BA:
    JSR PlaceObjectAtWindow     ; A5BA
    JSR RetryWindowToggleB      ; A5BD
    JSR CheckAnimLastTick       ; A5C0
    BNE B063_A5C8               ; A5C3
    JSR StartWindowToggleB      ; A5C5
B063_A5C8:
    JSR CheckType8Hit           ; A5C8
    RTS                         ; A5CB
B063_A5CC:
; data region $0C65CC-$0C65CC (table): bank 063 $A5CC: low byte of the handler word $A5D5 at +0 of action record $A5CC (object type 8, group 0, set 0, action 11: entry 11 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A5CD at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A5D5 runs), so this byte is really read; it is also the discarded read after the RTS at $A5CB, which is why its own flag proves nothing
    .addr B063_A5D5             ; A5CC
    .byte $18,$01,$00,$00,$00,$00,$61
B063_A5D5:
    JSR PlaceObjectAtWindow     ; A5D5
    JSR RetryWindowToggleC      ; A5D8
    JSR CheckAnimLastTick       ; A5DB
    BNE B063_A5E3               ; A5DE
    JSR StartWindowToggleC      ; A5E0
B063_A5E3:
    JSR CheckType8Hit           ; A5E3
    RTS                         ; A5E6
B063_A5E7:
; data region $0C65E7-$0C65E7 (table): bank 063 $A5E7: low byte of the handler word $A5F1 at +0 of action record $A5E7 (object type 8, group 0, set 0, action 12: entry 12 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A5E8 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A5F1 runs), so this byte is really read; it is also the discarded read after the RTS at $A5E6, which is why its own flag proves nothing
    .addr B063_A5F1             ; A5E7
    .byte $10,$02,$00,$00,$00,$00,$37,$38
B063_A5F1:
    TXA                         ; A5F1
    ORA #$80                    ; A5F2
    STA CarriedObject           ; A5F4
    JSR PlaceObjectBesideObject05B1; A5F7
    JSR ClearObjectIf0580       ; A5FA
    RTS                         ; A5FD
B063_A5FE:
; data region $0C65FE-$0C65FE (table): bank 063 $A5FE: low byte of the handler word $A608 at +0 of action record $A5FE (object type 8, group 0, set 0, action 13: entry 13 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A5FF at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A608 runs), so this byte is really read; it is also the discarded read after the RTS at $A5FD, which is why its own flag proves nothing
    .addr B063_A608             ; A5FE
    .byte $10,$02,$00,$00,$00,$00,$3B,$3C
B063_A608:
    TXA                         ; A608
    ORA #$80                    ; A609
    STA CarriedObject           ; A60B
    JSR PlaceObjectBesideObject05B1; A60E
    JSR ClearObjectIf0580       ; A611
    RTS                         ; A614
B063_A615:
; data region $0C6615-$0C6615 (table): bank 063 $A615: low byte of the handler word $A61F at +0 of action record $A615 (object type 8, group 0, set 0, action 14: entry 14 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A616 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A61F runs), so this byte is really read; it is also the discarded read after the RTS at $A614, which is why its own flag proves nothing
    .addr B063_A61F             ; A615
    .byte $10,$02,$00,$00,$00,$00,$3F,$40
B063_A61F:
    TXA                         ; A61F
    ORA #$80                    ; A620
    STA CarriedObject           ; A622
    JSR PlaceObjectBesideObject05B1; A625
    JSR ClearObjectIf0580       ; A628
    RTS                         ; A62B
B063_A62C:
; data region $0C662C-$0C662C (table): bank 063 $A62C: low byte of the handler word $A636 at +0 of action record $A62C (object type 8, group 0, set 0, action 15: entry 15 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A62D at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A636 runs), so this byte is really read; it is also the discarded read after the RTS at $A62B, which is why its own flag proves nothing
    .addr B063_A636             ; A62C
    .byte $10,$02,$00,$00,$00,$00,$43,$44
B063_A636:
    TXA                         ; A636
    ORA #$80                    ; A637
    STA CarriedObject           ; A639
    JSR PlaceObjectBesideObject05B1; A63C
    JSR ClearObjectIf0580       ; A63F
    RTS                         ; A642
B063_A643:
; data region $0C6643-$0C6643 (table): bank 063 $A643: low byte of the handler word $A64D at +0 of action record $A643 (object type 8, group 0, set 0, action 16: entry 16 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A644 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A64D runs), so this byte is really read; it is also the discarded read after the RTS at $A642, which is why its own flag proves nothing
    .addr B063_A64D             ; A643
    .byte $10,$02,$00,$00,$00,$00,$47,$48
B063_A64D:
    TXA                         ; A64D
    ORA #$80                    ; A64E
    STA CarriedObject           ; A650
    JSR PlaceObjectBesideObject05B1; A653
    JSR ClearObjectIf0580       ; A656
    RTS                         ; A659
B063_A65A:
; data region $0C665A-$0C665A (table): bank 063 $A65A: low byte of the handler word $A664 at +0 of action record $A65A (object type 8, group 0, set 0, action 17: entry 17 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A65B at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A664 runs), so this byte is really read; it is also the discarded read after the RTS at $A659, which is why its own flag proves nothing
    .addr B063_A664             ; A65A
    .byte $10,$02,$00,$00,$00,$00,$4B,$4C
B063_A664:
    TXA                         ; A664
    ORA #$80                    ; A665
    STA CarriedObject           ; A667
    JSR PlaceObjectBesideObject05B1; A66A
    JSR ClearObjectIf0580       ; A66D
    RTS                         ; A670
B063_A671:
; data region $0C6671-$0C6671 (table): bank 063 $A671: low byte of the handler word $A67B at +0 of action record $A671 (object type 8, group 0, set 0, action 18: entry 18 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A672 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A67B runs), so this byte is really read; it is also the discarded read after the RTS at $A670, which is why its own flag proves nothing
    .addr B063_A67B             ; A671
    .byte $10,$02,$00,$00,$00,$00,$4F,$50
B063_A67B:
    TXA                         ; A67B
    ORA #$80                    ; A67C
    STA CarriedObject           ; A67E
    JSR PlaceObjectBesideObject05B1; A681
    JSR ClearObjectIf0580       ; A684
    RTS                         ; A687
B063_A688:
; data region $0C6688-$0C6688 (table): bank 063 $A688: low byte of the handler word $A692 at +0 of action record $A688 (object type 8, group 0, set 0, action 19: entry 19 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A689 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A692 runs), so this byte is really read; it is also the discarded read after the RTS at $A687, which is why its own flag proves nothing
    .addr B063_A692             ; A688
    .byte $10,$02,$00,$00,$00,$00,$53,$54
B063_A692:
    TXA                         ; A692
    ORA #$80                    ; A693
    STA CarriedObject           ; A695
    JSR PlaceObjectBesideObject05B1; A698
    JSR ClearObjectIf0580       ; A69B
    RTS                         ; A69E
B063_A69F:
; data region $0C669F-$0C669F (table): bank 063 $A69F: low byte of the handler word $A6A9 at +0 of action record $A69F (object type 8, group 0, set 0, action 20: entry 20 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A6A0 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A6A9 runs), so this byte is really read; it is also the discarded read after the RTS at $A69E, which is why its own flag proves nothing
    .addr B063_A6A9             ; A69F
    .byte $10,$02,$00,$00,$00,$00,$57,$58
B063_A6A9:
    TXA                         ; A6A9
    ORA #$80                    ; A6AA
    STA CarriedObject           ; A6AC
    JSR PlaceObjectBesideObject05B1; A6AF
    JSR ClearObjectIf0580       ; A6B2
    RTS                         ; A6B5
B063_A6B6:
; data region $0C66B6-$0C66B6 (table): bank 063 $A6B6: low byte of the handler word $A6C0 at +0 of action record $A6B6 (object type 8, group 0, set 0, action 21: entry 21 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A6B7 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A6C0 runs), so this byte is really read; it is also the discarded read after the RTS at $A6B5, which is why its own flag proves nothing
    .addr B063_A6C0             ; A6B6
    .byte $10,$02,$00,$00,$00,$00,$5B,$5C
B063_A6C0:
    TXA                         ; A6C0
    ORA #$80                    ; A6C1
    STA CarriedObject           ; A6C3
    JSR PlaceObjectBesideObject05B1; A6C6
    JSR ClearObjectIf0580       ; A6C9
    RTS                         ; A6CC
B063_A6CD:
; data region $0C66CD-$0C66CD (table): bank 063 $A6CD: low byte of the handler word $A6D7 at +0 of action record $A6CD (object type 8, group 0, set 0, action 22: entry 22 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A6CE at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A6D7 runs), so this byte is really read; it is also the discarded read after the RTS at $A6CC, which is why its own flag proves nothing
    .addr B063_A6D7             ; A6CD
    .byte $10,$02,$00,$00,$00,$00,$5F,$60
B063_A6D7:
    TXA                         ; A6D7
    ORA #$80                    ; A6D8
    STA CarriedObject           ; A6DA
    JSR PlaceObjectBesideObject05B1; A6DD
    JSR ClearObjectIf0580       ; A6E0
    RTS                         ; A6E3
B063_A6E4:
; data region $0C66E4-$0C66E4 (table): bank 063 $A6E4: low byte of the handler word $A6EE at +0 of action record $A6E4 (object type 8, group 0, set 0, action 23: entry 23 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A6E5 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A6EE runs), so this byte is really read; it is also the discarded read after the RTS at $A6E3, which is why its own flag proves nothing
    .addr B063_A6EE             ; A6E4
    .byte $10,$02,$00,$00,$00,$00,$63,$64
B063_A6EE:
    TXA                         ; A6EE
    ORA #$80                    ; A6EF
    STA CarriedObject           ; A6F1
    JSR PlaceObjectBesideObject05B1; A6F4
    JSR ClearObjectIf0580       ; A6F7
    RTS                         ; A6FA
B063_A6FB:
; data region $0C66FB-$0C66FB (table): bank 063 $A6FB: low byte of the handler word $A705 at +0 of action record $A6FB (object type 8, group 0, set 0, action 24: entry 24 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A6FC at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A705 runs), so this byte is really read; it is also the discarded read after the RTS at $A6FA, which is why its own flag proves nothing
    .addr B063_A705             ; A6FB
    .byte $10,$02,$00,$00,$00,$00,$37,$38
B063_A705:
    JSR ClearObjectBelowE0      ; A705
    RTS                         ; A708
B063_A709:
; data region $0C6709-$0C6709 (table): bank 063 $A709: low byte of the handler word $A713 at +0 of action record $A709 (object type 8, group 0, set 0, action 25: entry 25 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A70A at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A713 runs), so this byte is really read; it is also the discarded read after the RTS at $A708, which is why its own flag proves nothing
    .addr B063_A713             ; A709
    .byte $10,$02,$00,$00,$00,$00,$3B,$3C
B063_A713:
    JSR ClearObjectBelowE0      ; A713
    RTS                         ; A716
B063_A717:
; data region $0C6717-$0C6717 (table): bank 063 $A717: low byte of the handler word $A721 at +0 of action record $A717 (object type 8, group 0, set 0, action 26: entry 26 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A718 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A721 runs), so this byte is really read; it is also the discarded read after the RTS at $A716, which is why its own flag proves nothing
    .addr B063_A721             ; A717
    .byte $10,$02,$00,$00,$00,$00,$3F,$40
B063_A721:
    JSR ClearObjectBelowE0      ; A721
    RTS                         ; A724
B063_A725:
; data region $0C6725-$0C6725 (table): bank 063 $A725: low byte of the handler word $A72F at +0 of action record $A725 (object type 8, group 0, set 0, action 27: entry 27 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A726 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A72F runs), so this byte is really read; it is also the discarded read after the RTS at $A724, which is why its own flag proves nothing
    .addr B063_A72F             ; A725
    .byte $10,$02,$00,$00,$00,$00,$43,$44
B063_A72F:
    JSR ClearObjectBelowE0      ; A72F
    RTS                         ; A732
B063_A733:
; data region $0C6733-$0C6733 (table): bank 063 $A733: low byte of the handler word $A73D at +0 of action record $A733 (object type 8, group 0, set 0, action 28: entry 28 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A734 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A73D runs), so this byte is really read; it is also the discarded read after the RTS at $A732, which is why its own flag proves nothing
    .addr B063_A73D             ; A733
    .byte $10,$02,$00,$00,$00,$00,$47,$48
B063_A73D:
    JSR ClearObjectBelowE0      ; A73D
    RTS                         ; A740
B063_A741:
; data region $0C6741-$0C6741 (table): bank 063 $A741: first byte (low byte of the handler word $A74B) of the action record $A741 of object type 8 (entry 29 of its action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0) just before the high byte $A742; the rest of the record is noted at $A742: type 8's actions are computed (ObjAction + 12 at $B141/$B1AD), action 29 did not occur in the recordings while the neighbouring records $A733 and $A74F (actions 28 and 30, same layout and handler) were read; the flag on $A741 itself is only the discarded read after the RTS at $A740
    .addr B063_A74B             ; A741
    .byte $10,$02,$00,$00,$00,$00,$4B,$4C
B063_A74B:
    JSR ClearObjectBelowE0      ; A74B
    RTS                         ; A74E
B063_A74F:
; data region $0C674F-$0C674F (table): first byte of a data block right after an RTS: the word at file $0C6497 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B063_A759             ; A74F
    .byte $10,$02,$00,$00,$00,$00,$4F,$50
B063_A759:
    JSR ClearObjectBelowE0      ; A759
    RTS                         ; A75C
B063_A75D:
; data region $0C675D-$0C675D (table): bank 063 $A75D: low byte of the handler word $A767 at +0 of action record $A75D (object type 8, group 0, set 0, action 31: entry 31 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A75E at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A767 runs), so this byte is really read; it is also the discarded read after the RTS at $A75C, which is why its own flag proves nothing
    .addr B063_A767             ; A75D
    .byte $10,$02,$00,$00,$00,$00,$53,$54
B063_A767:
    JSR ClearObjectBelowE0      ; A767
    RTS                         ; A76A
B063_A76B:
; data region $0C676B-$0C676B (table): bank 063 $A76B: low byte of the handler word $A775 at +0 of action record $A76B (object type 8, group 0, set 0, action 32: entry 32 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A76C at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A775 runs), so this byte is really read; it is also the discarded read after the RTS at $A76A, which is why its own flag proves nothing
    .addr B063_A775             ; A76B
    .byte $10,$02,$00,$00,$00,$00,$57,$58
B063_A775:
    JSR ClearObjectBelowE0      ; A775
    RTS                         ; A778
B063_A779:
; data region $0C6779-$0C6779 (table): bank 063 $A779: low byte of the handler word $A783 at +0 of action record $A779 (object type 8, group 0, set 0, action 33: entry 33 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A77A at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A783 runs), so this byte is really read; it is also the discarded read after the RTS at $A778, which is why its own flag proves nothing
    .addr B063_A783             ; A779
    .byte $10,$02,$00,$00,$00,$00,$5B,$5C
B063_A783:
    JSR ClearObjectBelowE0      ; A783
    RTS                         ; A786
B063_A787:
; data region $0C6787-$0C6787 (table): bank 063 $A787: low byte of the handler word $A791 at +0 of action record $A787 (object type 8, group 0, set 0, action 34: entry 34 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A788 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A791 runs), so this byte is really read; it is also the discarded read after the RTS at $A786, which is why its own flag proves nothing
    .addr B063_A791             ; A787
    .byte $10,$02,$00,$00,$00,$00,$5F,$60
B063_A791:
    JSR ClearObjectBelowE0      ; A791
    RTS                         ; A794
B063_A795:
; data region $0C6795-$0C6795 (table): bank 063 $A795: low byte of the handler word $A79F at +0 of action record $A795 (object type 8, group 0, set 0, action 35: entry 35 of action list $A45B), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A796 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A79F runs), so this byte is really read; it is also the discarded read after the RTS at $A794, which is why its own flag proves nothing
    .addr B063_A79F             ; A795
    .byte $10,$02,$00,$00,$00,$00,$63,$64
B063_A79F:
    JSR ClearObjectBelowE0      ; A79F
    RTS                         ; A7A2
B063_A7A3:
; data region $0C67A3-$0C67A3 (table): bank 063 $A7A3: low byte of entry 0 (word $A7A5, the set list) of the group list $A7A3 of object type 9 (type table $A001 entry 9), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A7A4 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A7A2, so its own flag proves nothing
    .addr B063_A7A5             ; A7A3
B063_A7A5:
    .addr B063_A7A7             ; A7A5
B063_A7A7:
    .addr B063_A7AB             ; A7A7
    .addr B063_A7C7             ; A7A9
B063_A7AB:
    .addr B063_A7B4             ; A7AB
    .byte $80,$01,$00,$00,$00,$00
; data region $0C67B3-$0C67B3 (unused): frame list byte ($1B) of the action-0 record $A7AB of object type 9 (count 1): its handler $A7B4 switches the object to action 1 on its first call (LDA #$01, STA ObjAction, conversion bit set at $A7B7-$A7C3), so EVTActFun never reads this list; the handler ran in recorded play and this byte was not read
    .byte $1B
B063_A7B4:
    JSR StartObjectFall         ; A7B4
    LDA #$01                    ; A7B7
    STA ObjAction,X             ; A7B9
    LDA ObjConvert,X            ; A7BC
    AND #$8F                    ; A7BF
    ORA #$A0                    ; A7C1
    STA ObjConvert,X            ; A7C3
    RTS                         ; A7C6
B063_A7C7:
; data region $0C67C7-$0C67C7 (table): bank 063 $A7C7: low byte of the handler word $A7D0 at +0 of action record $A7C7 (object type 9, group 0, set 0, action 1: entry 1 of action list $A7A7), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A7C8 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A7D0 runs), so this byte is really read; it is also the discarded read after the RTS at $A7C6, which is why its own flag proves nothing
    .addr B063_A7D0             ; A7C7
    .byte $80,$01,$00,$00,$00,$00,$1B
B063_A7D0:
    JSR ClearObjectBelowE0Alt   ; A7D0
    JSR CheckType09Hit          ; A7D3
    JSR BounceObjectAtSides     ; A7D6
    RTS                         ; A7D9
B063_A7DA:
; data region $0C67DA-$0C67DA (table): bank 063 $A7DA: low byte of entry 0 (word $A7DC, the set list) of the group list $A7DA of object type 10 (type table $A001 entry 10), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A7DB at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A7D9, so its own flag proves nothing
    .addr B063_A7DC             ; A7DA
B063_A7DC:
    .addr B063_A7DE             ; A7DC
B063_A7DE:
    .addr B063_A7E2             ; A7DE
    .addr B063_A7FE             ; A7E0
B063_A7E2:
    .addr B063_A7EB             ; A7E2
    .byte $80,$01,$00,$00,$00,$00
; data region $0C67EA-$0C67EA (unused): frame list byte ($1C) of the action-0 record $A7E2 of object type 10 (count 1): its handler $A7EB switches to action 1 on its first call ($A7F0), so EVTActFun never reads it (not read in recorded play, where the handler ran)
    .byte $1C
B063_A7EB:
    JSR StartObjectFall         ; A7EB
    LDA #$01                    ; A7EE
    STA ObjAction,X             ; A7F0
    LDA ObjConvert,X            ; A7F3
    AND #$8F                    ; A7F6
    ORA #$A0                    ; A7F8
    STA ObjConvert,X            ; A7FA
    RTS                         ; A7FD
B063_A7FE:
; data region $0C67FE-$0C67FE (table): bank 063 $A7FE: low byte of the handler word $A807 at +0 of action record $A7FE (object type 10, group 0, set 0, action 1: entry 1 of action list $A7DE), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A7FF at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A807 runs), so this byte is really read; it is also the discarded read after the RTS at $A7FD, which is why its own flag proves nothing
    .addr B063_A807             ; A7FE
    .byte $80,$01,$00,$00,$00,$00,$1C
B063_A807:
    JSR ClearObjectBelowE0Alt   ; A807
    JSR CheckType0AHit          ; A80A
    JSR BounceObjectAtSides     ; A80D
    RTS                         ; A810
B063_A811:
; data region $0C6811-$0C6811 (table): bank 063 $A811: low byte of entry 0 (word $A813, the set list) of the group list $A811 of object type 11 (type table $A001 entry 11), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A812 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A810, so its own flag proves nothing
    .addr B063_A813             ; A811
B063_A813:
    .addr B063_A815             ; A813
B063_A815:
    .addr B063_A819             ; A815
    .addr B063_A835             ; A817
B063_A819:
    .addr B063_A822             ; A819
    .byte $80,$01,$00,$00,$00,$00
; data region $0C6821-$0C6821 (unused): frame list byte ($1D) of the action-0 record $A819 of object type 11 (count 1): its handler $A822 switches to action 1 on its first call ($A827), so EVTActFun never reads it (not read in recorded play, where the handler ran)
    .byte $1D
B063_A822:
    JSR StartObjectFall         ; A822
    LDA #$01                    ; A825
    STA ObjAction,X             ; A827
    LDA ObjConvert,X            ; A82A
    AND #$8F                    ; A82D
    ORA #$A0                    ; A82F
    STA ObjConvert,X            ; A831
    RTS                         ; A834
B063_A835:
; data region $0C6835-$0C6835 (table): bank 063 $A835: low byte of the handler word $A83E at +0 of action record $A835 (object type 11, group 0, set 0, action 1: entry 1 of action list $A815), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A836 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A83E runs), so this byte is really read; it is also the discarded read after the RTS at $A834, which is why its own flag proves nothing
    .addr B063_A83E             ; A835
    .byte $80,$01,$00,$00,$00,$00,$1D
B063_A83E:
    JSR ClearObjectBelowE0Alt   ; A83E
    JSR CheckType0BHit          ; A841
    JSR BounceObjectAtSides     ; A844
    RTS                         ; A847
B063_A848:
; data region $0C6848-$0C6848 (table): bank 063 $A848: low byte of entry 0 (word $A84A, the set list) of the group list $A848 of object type 12 (type table $A001 entry 12), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A849 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A847, so its own flag proves nothing
    .addr B063_A84A             ; A848
B063_A84A:
    .addr B063_A84C             ; A84A
B063_A84C:
    .addr B063_A850             ; A84C
    .addr B063_A86C             ; A84E
B063_A850:
    .addr B063_A859             ; A850
    .byte $80,$01,$00,$00,$00,$00
; data region $0C6858-$0C6858 (unused): frame list byte ($1E) of the action-0 record $A850 of object type 12 (count 1): its handler $A859 switches to action 1 on its first call ($A85E), so EVTActFun never reads it (not read in recorded play, where the handler ran)
    .byte $1E
B063_A859:
    JSR StartObjectFall         ; A859
    LDA #$01                    ; A85C
    STA ObjAction,X             ; A85E
    LDA ObjConvert,X            ; A861
    AND #$8F                    ; A864
    ORA #$A0                    ; A866
    STA ObjConvert,X            ; A868
    RTS                         ; A86B
B063_A86C:
; data region $0C686C-$0C686C (table): bank 063 $A86C: low byte of the handler word $A875 at +0 of action record $A86C (object type 12, group 0, set 0, action 1: entry 1 of action list $A84C), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A86D at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A875 runs), so this byte is really read; it is also the discarded read after the RTS at $A86B, which is why its own flag proves nothing
    .addr B063_A875             ; A86C
    .byte $80,$01,$00,$00,$00,$00,$1E
B063_A875:
    JSR ClearObjectBelowE0Alt   ; A875
    JSR CheckType0CHit          ; A878
    JSR BounceObjectAtSides     ; A87B
    RTS                         ; A87E
B063_A87F:
; data region $0C687F-$0C687F (table): bank 063 $A87F: low byte of entry 0 (word $A881, the set list) of the group list $A87F of object type 13 (type table $A001 entry 13), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A880 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A87E, so its own flag proves nothing
    .addr B063_A881             ; A87F
B063_A881:
    .addr B063_A883             ; A881
B063_A883:
    .addr B063_A887             ; A883
    .addr B063_A8A4             ; A885
B063_A887:
    .addr B063_A891             ; A887
    .byte $08,$02,$00,$00,$00,$00
; data region $0C688F-$0C6890 (unused): frame list ($1F,$20) of the action-0 record $A887 of object type 13 (count 2): its handler $A891 switches to action 1 on its first call ($A896), so EVTActFun never reads it (not read in recorded play, where the handler ran)
    .byte $1F,$20
B063_A891:
    JSR StartObjectFall         ; A891
    LDA #$01                    ; A894
    STA ObjAction,X             ; A896
    LDA ObjConvert,X            ; A899
    AND #$8F                    ; A89C
    ORA #$A0                    ; A89E
    STA ObjConvert,X            ; A8A0
    RTS                         ; A8A3
B063_A8A4:
; data region $0C68A4-$0C68A4 (table): bank 063 $A8A4: low byte of the handler word $A8AE at +0 of action record $A8A4 (object type 13, group 0, set 0, action 1: entry 1 of action list $A883), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A8A5 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A8AE runs), so this byte is really read; it is also the discarded read after the RTS at $A8A3, which is why its own flag proves nothing
    .addr B063_A8AE             ; A8A4
    .byte $08,$02,$00,$00,$00,$00,$1F,$20
B063_A8AE:
    JSR ClearObjectBelowE0Alt   ; A8AE
    JSR CheckType0DHit          ; A8B1
    JSR BounceObjectAtSides     ; A8B4
    RTS                         ; A8B7
B063_A8B8:
; data region $0C68B8-$0C68B8 (table): bank 063 $A8B8: low byte of entry 0 (word $A8BA, the set list) of the group list $A8B8 of object type 14 (type table $A001 entry 14), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A8B9 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A8B7, so its own flag proves nothing
    .addr B063_A8BA             ; A8B8
B063_A8BA:
    .addr B063_A8BC             ; A8BA
B063_A8BC:
    .addr B063_A8C0             ; A8BC
    .addr B063_A8DC             ; A8BE
B063_A8C0:
    .addr B063_A8C9             ; A8C0
    .byte $80,$01,$00,$00,$00,$00
; data region $0C68C8-$0C68C8 (unused): frame list byte ($23) of the action-0 record $A8C0 of object type 14 (count 1): its handler $A8C9 switches to action 1 on its first call ($A8CE), so EVTActFun never reads it (not read in recorded play, where the handler ran)
    .byte $23
B063_A8C9:
    JSR StartObjectFall         ; A8C9
    LDA #$01                    ; A8CC
    STA ObjAction,X             ; A8CE
    LDA ObjConvert,X            ; A8D1
    AND #$8F                    ; A8D4
    ORA #$A0                    ; A8D6
    STA ObjConvert,X            ; A8D8
    RTS                         ; A8DB
B063_A8DC:
; data region $0C68DC-$0C68DC (table): bank 063 $A8DC: low byte of the handler word $A8E5 at +0 of action record $A8DC (object type 14, group 0, set 0, action 1: entry 1 of action list $A8BC), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A8DD at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A8E5 runs), so this byte is really read; it is also the discarded read after the RTS at $A8DB, which is why its own flag proves nothing
    .addr B063_A8E5             ; A8DC
    .byte $80,$01,$00,$00,$00,$00,$23
B063_A8E5:
    JSR ClearObjectBelowE0Alt   ; A8E5
    JSR CheckType0EHit          ; A8E8
    JSR BounceObjectAtSides     ; A8EB
    RTS                         ; A8EE
B063_A8EF:
; data region $0C68EF-$0C68FD (table): bank 063 $A8EF-$A8FD: the object tables of type 15 ($0F), entry 15 (word at $A01F) of the type table $A001: group list $A8EF (word $A8F1), set list $A8F1 (word $A8F3), action list $A8F3 (one word, $A8F5) and the action-0 record $A8F5 (handler word $A8FE, ticks $10, 1 frame, speed bytes $00,$00,$80,$FF, frame $24), read by EVTCVTFun ($EA1A-$EA5E; the speed bytes by SetObjectSpeed $ED4D-$ED6B, the frame by EVTActFun $EB06) for a type-15 object; SpawnType0F ($B5D3, called at $B3DC by the type-13 hit code) creates one with action 0 and anim set 0, which did not happen in the recordings: $A8EF is flagged only as the discarded read after the RTS at $A8EE
    .byte $F1,$A8,$F3,$A8,$F5,$A8,$FE,$A8,$10,$01,$00,$00,$80,$FF,$24
; data region $0C68FE-$0C6906 (code): bank 063 $A8FE-$A906: start of the action-0 handler $A8FE of object type 15 (handler word of the record $A8F5): STX $05B2, LDA #$00, STA $08C0,X and the opcode of STA $0878,X at $A906; the rest is noted at $A907; EVTRunFun ($EAAD, JMP ($0004)) enters it for every type-15 object (created by SpawnType0F $B5D3, called at $B3DC), which did not happen in the recordings; $A906 is flagged only as the discarded read of the page-crossing branch at $A9F0
    STX Type15Slot              ; A8FE
    LDA #$00                    ; A901
    STA ObjXHi,X                ; A903
    STA ObjYHi,X                ; A906
    LDA ObjXLo,X                ; A909
    CMP #$10                    ; A90C
    BCS B063_A918               ; A90E
    JSR ClearObject             ; A910
    LDA #$00                    ; A913
    STA Item0DTaken             ; A915
B063_A918:
    RTS                         ; A918
B063_A919:
; data region $0C6919-$0C6920 (table): the object tables of type 16 ($10): its set list $A919 (word $A91B), subset list $A91B (word $A91D) and action list $A91D (words $A921, $A972), read by EVTCVTFun ($EA1A-$EA46) for a type-16 object; SpawnType10 ($B62D, called by the type-13 hit code at $B3E4) creates it; no type-16 object was created in recorded play
    .addr B063_A91B             ; A919
B063_A91B:
    .addr B063_A91D             ; A91B
B063_A91D:
    .addr B063_A921             ; A91D
    .addr B063_A972             ; A91F
B063_A921:
; data region $0C6921-$0C6929 (table): the type-16 action-0 record $A921: handler word $A92A, ticks $08, count 1, flags, frame $FF; read by EVTCVTFun ($EA4C-$EA58) and EVTActFun when a type-16 object is in action 0
    .addr B063_A92A             ; A921
    .byte $08,$01,$00,$00,$00,$00,$FF
B063_A92A:
; data region $0C692A-$0C6971 (code): the type-16 action-0 handler $A92A (word at $A921): JSR $EE94, BNE $A971, LDA $0576, BNE $A940, JSR $EABB, JSR $BA02, LDA #$4A, JSR $E1FE, RTS; $A940 copies Y from the object $05B2 and X + $10, then action 1 with conversion ($A962-$A96E), RTS $A971
    JSR CheckAnimLastTick       ; A92A
    BNE B063_A971               ; A92D
    LDA Item0DTaken             ; A92F
    BNE B063_A940               ; A932
    JSR ClearObject             ; A934
    JSR SumState4UpWindowCounts ; A937
    LDA #$4A                    ; A93A
    JSR SetStateMajor           ; A93C
    RTS                         ; A93F
B063_A940:
    LDY Type15Slot              ; A940
    LDA ObjXLo,Y                ; A943
    STA ObjXLo,X                ; A946
    CMP #$E0                    ; A949
    BCS B063_A971               ; A94B
    LDA ObjYLo,Y                ; A94D
    CLC                         ; A950
    ADC #$10                    ; A951
    STA ObjYLo,X                ; A953
    CMP #$A0                    ; A956
    BCS B063_A971               ; A958
    LDA #$00                    ; A95A
    STA ObjXHi,X                ; A95C
    STA ObjYHi,X                ; A95F
    LDA #$01                    ; A962
    STA ObjAction,X             ; A964
    LDA ObjConvert,X            ; A967
    AND #$8F                    ; A96A
    ORA #$A0                    ; A96C
    STA ObjConvert,X            ; A96E
B063_A971:
    RTS                         ; A971
B063_A972:
; data region $0C6972-$0C697B (table): the type-16 action-1 record $A972: handler word $A97C, ticks $02, count 2, flags, frames $25,$26; read by EVTCVTFun and EVTActFun (count 2) when a type-16 object is in action 1 (set at $A962)
    .addr B063_A97C             ; A972
    .byte $02,$02,$00,$00,$00,$00,$25,$26
B063_A97C:
; data region $0C697C-$0C69AB (code): the type-16 action-1 handler $A97C (word at $A972): JSR $EE94, BNE $A99B, Y + 8 and X + $20 per call until Y >= $E0 or X >= $A0, then action 0 with conversion ($A99C-$A9AB), RTS
    JSR CheckAnimLastTick       ; A97C
    BNE B063_A99B               ; A97F
    LDA ObjXLo,X                ; A981
    CLC                         ; A984
    ADC #$08                    ; A985
    STA ObjXLo,X                ; A987
    CMP #$E0                    ; A98A
    BCS B063_A99C               ; A98C
    LDA ObjYLo,X                ; A98E
    CLC                         ; A991
    ADC #$20                    ; A992
    STA ObjYLo,X                ; A994
    CMP #$A0                    ; A997
    BCS B063_A99C               ; A999
B063_A99B:
    RTS                         ; A99B
B063_A99C:
    LDA #$00                    ; A99C
    STA ObjAction,X             ; A99E
    LDA ObjConvert,X            ; A9A1
    AND #$8F                    ; A9A4
    ORA #$A0                    ; A9A6
    STA ObjConvert,X            ; A9A8
    RTS                         ; A9AB
B063_A9AC:
    .addr B063_A9AE             ; A9AC
B063_A9AE:
    .addr B063_A9B0             ; A9AE
B063_A9B0:
    .addr B063_A9B4             ; A9B0
    .addr B063_A9CD             ; A9B2
B063_A9B4:
    .addr B063_A9C0             ; A9B4
    .byte $08,$04,$00,$00,$40,$FF,$31,$32,$33,$34
B063_A9C0:
    LDA ObjXLo,X                ; A9C0
    CMP #$80                    ; A9C3
    BCS B063_A9CC               ; A9C5
    LDA #$48                    ; A9C7
    JSR SetStateMajor           ; A9C9
B063_A9CC:
    RTS                         ; A9CC
B063_A9CD:
; data region $0C69CD-$0C69CD (table): bank 063 $A9CD: low byte of the handler word $A9D9 at +0 of action record $A9CD (object type 17, group 0, set 0, action 1: entry 1 of action list $A9B0), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A9CE at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A9D9 runs), so this byte is really read; it is also the discarded read after the RTS at $A9CC, which is why its own flag proves nothing
    .addr B063_A9D9             ; A9CD
    .byte $08,$04,$00,$00,$00,$00,$31,$32,$33,$34
B063_A9D9:
    RTS                         ; A9D9
B063_A9DA:
; data region $0C69DA-$0C69DA (table): bank 063 $A9DA: low byte of entry 0 (word $A9DC, the set list) of the group list $A9DA of object type 18 (type table $A001 entry 18), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A9DB at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A9D9, so its own flag proves nothing
    .addr B063_A9DC             ; A9DA
B063_A9DC:
    .addr B063_A9DE             ; A9DC
B063_A9DE:
    .addr B063_A9E2             ; A9DE
    .addr B063_AA07             ; A9E0
B063_A9E2:
    .addr B063_A9EB             ; A9E2
    .byte $08,$01,$C0,$00,$00,$00,$65
B063_A9EB:
    LDA ObjYLo,X                ; A9EB
    CMP #$68                    ; A9EE
    BCC B063_AA06               ; A9F0
    LDA #$11                    ; A9F2
    STA SndRequest              ; A9F4
    LDA #$01                    ; A9F7
    STA ObjAction,X             ; A9F9
    LDA ObjConvert,X            ; A9FC
    AND #$8F                    ; A9FF
    ORA #$80                    ; AA01
    STA ObjConvert,X            ; AA03
B063_AA06:
    RTS                         ; AA06
B063_AA07:
; data region $0C6A07-$0C6A07 (table): bank 063 $AA07: low byte of the handler word $AA22 at +0 of action record $AA07 (object type 18, group 0, set 0, action 1: entry 1 of action list $A9DE), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AA08 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AA22 runs), so this byte is really read; it is also the discarded read after the RTS at $AA06, which is why its own flag proves nothing
    .addr B063_AA22             ; AA07
    .byte $08,$13,$00,$00,$00,$00,$66,$67,$68,$69,$6A,$69,$6A,$6B,$6C,$6D
    .byte $6E,$69,$6A,$69,$6A,$6B,$6C,$6D,$6E
B063_AA22:
    JSR CheckAnimLastTick       ; AA22
    BNE B063_AA2F               ; AA25
    JSR SumState4UpWindowCounts ; AA27
    LDA #$4A                    ; AA2A
    JSR SetStateMajor           ; AA2C
B063_AA2F:
    RTS                         ; AA2F
B063_AA30:
; data region $0C6A30-$0C6A30 (table): bank 063 $AA30: low byte of entry 0 (word $AA32, the set list) of the group list $AA30 of object type 19 (type table $A001 entry 19), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $AA31 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $AA2F, so its own flag proves nothing
    .addr B063_AA32             ; AA30
B063_AA32:
    .addr B063_AA34             ; AA32
B063_AA34:
    .addr B063_AA3A             ; AA34
    .addr B063_AA67             ; AA36
    .addr B063_AA92             ; AA38
B063_AA3A:
    .addr B063_AA44             ; AA3A
    .byte $08,$02,$00,$00,$00,$FF,$03,$04
B063_AA44:
    STX TruckSlot               ; AA44
    LDA ObjXLo,X                ; AA47
    CMP #$80                    ; AA4A
    BCS B063_AA66               ; AA4C
    JSR SpawnType14Action0      ; AA4E
    JSR SpawnType14Action1      ; AA51
    JSR SpawnType14Action2      ; AA54
    LDA #$01                    ; AA57
    STA ObjAction,X             ; AA59
    LDA ObjConvert,X            ; AA5C
    AND #$8F                    ; AA5F
    ORA #$80                    ; AA61
    STA ObjConvert,X            ; AA63
B063_AA66:
    RTS                         ; AA66
B063_AA67:
; data region $0C6A67-$0C6A67 (table): bank 063 $AA67: low byte of the handler word $AA71 at +0 of action record $AA67 (object type 19, group 0, set 0, action 1: entry 1 of action list $AA34), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AA68 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AA71 runs), so this byte is really read; it is also the discarded read after the RTS at $AA66, which is why its own flag proves nothing
    .addr B063_AA71             ; AA67
    .byte $08,$02,$00,$00,$00,$00,$03,$04
B063_AA71:
    STX TruckSlot               ; AA71
    INC Type15SpawnTimer        ; AA74
    LDA Type15SpawnTimer        ; AA77
    CMP #$20                    ; AA7A
    BCC B063_AA91               ; AA7C
    LDA WindowCountLeft         ; AA7E
    BEQ B063_AA91               ; AA81
    LDA #$00                    ; AA83
    STA Type15SpawnTimer        ; AA85
    INC Type15Pending           ; AA88
    DEC WindowCountLeft         ; AA8B
    JSR SpawnType15             ; AA8E
B063_AA91:
    RTS                         ; AA91
B063_AA92:
; data region $0C6A92-$0C6A92 (table): bank 063 $AA92: low byte of the handler word $AA9C at +0 of action record $AA92 (object type 19, group 0, set 0, action 2: entry 2 of action list $AA34), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AA93 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AA9C runs), so this byte is really read; it is also the discarded read after the RTS at $AA91, which is why its own flag proves nothing
    .addr B063_AA9C             ; AA92
    .byte $08,$02,$00,$00,$00,$FF,$03,$04
B063_AA9C:
    STX TruckSlot               ; AA9C
    LDA ObjXLo,X                ; AA9F
    BNE B063_AAA7               ; AAA2
    JSR AdvanceStageAlt         ; AAA4
B063_AAA7:
    RTS                         ; AAA7
B063_AAA8:
; data region $0C6AA8-$0C6AA8 (table): bank 063 $AAA8: low byte of entry 0 (word $AAAA, the set list) of the group list $AAA8 of object type 20 (type table $A001 entry 20), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $AAA9 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $AAA7, so its own flag proves nothing
    .addr B063_AAAA             ; AAA8
B063_AAAA:
    .addr B063_AAAC             ; AAAA
B063_AAAC:
    .addr B063_AAB2             ; AAAC
    .addr B063_AABC             ; AAAE
    .addr B063_AADD             ; AAB0
B063_AAB2:
    .addr B063_AABB             ; AAB2
    .byte $80,$01,$00,$00,$00,$00,$79
B063_AABB:
    RTS                         ; AABB
B063_AABC:
; data region $0C6ABC-$0C6ABC (table): bank 063 $AABC: low byte of the handler word $AACE at +0 of action record $AABC (object type 20, group 0, set 0, action 1: entry 1 of action list $AAAC), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AABD at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AACE runs), so this byte is really read; it is also the discarded read after the RTS at $AABB, which is why its own flag proves nothing
    .addr B063_AACE             ; AABC
    .byte $80,$01,$00,$00,$00,$00,$7A,$7B,$7C,$7D,$7E,$7F,$80,$81,$82,$83
B063_AACE:
    LDA ObjConvert,X            ; AACE
    ORA #$10                    ; AAD1
    STA ObjConvert,X            ; AAD3
    LDA ArrivalOnes             ; AAD6
    STA ObjAnimFrame,X          ; AAD9
    RTS                         ; AADC
B063_AADD:
; data region $0C6ADD-$0C6ADD (table): bank 063 $AADD: low byte of the handler word $AAEF at +0 of action record $AADD (object type 20, group 0, set 0, action 2: entry 2 of action list $AAAC), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AADE at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AAEF runs), so this byte is really read; it is also the discarded read after the RTS at $AADC, which is why its own flag proves nothing
    .addr B063_AAEF             ; AADD
    .byte $80,$01,$00,$00,$00,$00,$7A,$7B,$7C
; data region $0C6AE8-$0C6AEE (table): frame entries 3-9 ($7D-$83) of the 10-entry frame list of the record $AADD (tens digit of the arrival counter): its handler $AAEF freezes the animation (ObjConvert bit 4) and sets ObjAnimFrame = ArrivalTens (0-9, held at 9 by IncrementArrivalCount $B798), and EVTActFun reads the frame with Y = ObjAnimFrame; tens digits 3-9 did not occur in recorded play
    .byte $7D,$7E,$7F,$80,$81,$82,$83
B063_AAEF:
    LDA ObjConvert,X            ; AAEF
    ORA #$10                    ; AAF2
    STA ObjConvert,X            ; AAF4
    LDA ArrivalTens             ; AAF7
    STA ObjAnimFrame,X          ; AAFA
    RTS                         ; AAFD
B063_AAFE:
; data region $0C6AFE-$0C6AFE (table): bank 063 $AAFE: low byte of entry 0 (word $AB00, the set list) of the group list $AAFE of object type 21 (type table $A001 entry 21), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $AAFF at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $AAFD, so its own flag proves nothing
    .addr B063_AB00             ; AAFE
B063_AB00:
    .addr B063_AB02             ; AB00
B063_AB02:
    .addr B063_AB0C             ; AB02
    .addr B063_AB1A             ; AB04
; data region $0C6B06-$0C6B0B (unused): bank 063 $AB06-$AB0B: entries 2-4 (words $AB28, $AB36, $AB44) of the action table $AB02 of object type $15, read by EVTCVTFun ($EA33, Y = 2 x ObjAction) only for an object of that type; type $15 is spawned only by SpawnType15 ($B7A1, SpawnAction 0 at $B7A3; every STA SpawnType loads an immediate, the map spawner $D0FE never runs), and no store gives a type $15 object another action: of the ObjAction stores, the ,X ones are in handlers of types 0, 1, 3, 4, 5, 9-$0E, $12, $13 and $16 or routines called only from them (FlipActionBit0 from type 7, CheckType5Hit/CountType5Action0-1 from type 5, CheckType8Hit from type 8, CheckType3Hit from type 3, CheckBouncerFell from type 4, RestartType7FromSide from type 7) and InitObject ($EE23, SpawnAction); the ,Y ones target PadObjSlot (type 3, slot 0: $A2AE, $B413), TruckSlot (type $13, slots 1-7: $B771) and CarriedObject (DropCarriedObject $B1AD adds $0C); type $15's own handler $AB16 -> CheckType15Arrived $B74F stores none for itself
    .addr B063_AB28             ; AB06
    .addr B063_AB36             ; AB08
    .addr B063_AB44             ; AB0A
B063_AB0C:
    .addr B063_AB16             ; AB0C
    .byte $10,$02,$00,$00,$80,$FE,$6F,$70
B063_AB16:
    JSR CheckType15Arrived      ; AB16
    RTS                         ; AB19
B063_AB1A:
; data region $0C6B1A-$0C6B1A (unused): bank 063 $AB1A: first byte (low byte of the handler word $AB24) of the action-1 record $AB1A of object type $15, whose other bytes are noted at $AB1B: the record is named only by entry 1 (word at $AB04) of the action list $AB02, and a type-$15 object always has action 0 (see the note at $AB06), so EVTCVTFun ($EA4C) never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $AB1A anywhere else and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $AB19
    .addr B063_AB24             ; AB1A
    .byte $10,$02,$00,$00,$80,$FE,$71,$72
B063_AB24:
    .byte $20,$4F,$B7,$60
B063_AB28:
    .addr B063_AB32             ; AB28
    .byte $10,$02,$00,$00,$80,$FE,$73,$74
B063_AB32:
    .byte $20,$4F,$B7,$60
B063_AB36:
    .addr B063_AB40             ; AB36
    .byte $10,$02,$00,$00,$80,$FE,$75,$76
B063_AB40:
    .byte $20,$4F,$B7,$60
B063_AB44:
    .addr B063_AB4E             ; AB44
    .byte $10,$02,$00,$00,$80,$FE,$77,$78
B063_AB4E:
    .byte $20,$4F,$B7,$60
B063_AB52:
    .addr B063_AB54             ; AB52
B063_AB54:
    .addr B063_AB56             ; AB54
B063_AB56:
    .addr B063_AB62             ; AB56
    .addr B063_AB8F             ; AB58
    .addr B063_ABB2             ; AB5A
    .addr B063_ABD1             ; AB5C
    .addr B063_ABFE             ; AB5E
    .addr B063_AC21             ; AB60
B063_AB62:
    .addr B063_AB6B             ; AB62
    .byte $10,$01,$00,$00,$00,$00,$8E
B063_AB6B:
    LDA #$50                    ; AB6B
    STA ObjAccelXFrac,X         ; AB6D
    LDA #$00                    ; AB70
    STA ObjAccelXLo,X           ; AB72
    STA ObjAccelXHi,X           ; AB75
    LDA ObjXLo,X                ; AB78
    CMP #$80                    ; AB7B
    BCC B063_AB8E               ; AB7D
    LDA #$01                    ; AB7F
    STA ObjAction,X             ; AB81
    LDA ObjConvert,X            ; AB84
    AND #$8F                    ; AB87
    ORA #$80                    ; AB89
    STA ObjConvert,X            ; AB8B
B063_AB8E:
    RTS                         ; AB8E
B063_AB8F:
; data region $0C6B8F-$0C6B8F (table): bank 063 $AB8F: low byte of the handler word $AB98 at +0 of action record $AB8F (object type 22, group 0, set 0, action 1: entry 1 of action list $AB56), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AB90 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AB98 runs), so this byte is really read; it is also the discarded read after the RTS at $AB8E, which is why its own flag proves nothing
    .addr B063_AB98             ; AB8F
    .byte $80,$01,$00,$00,$00,$00,$8E
B063_AB98:
    LDA #$80                    ; AB98
    STA ObjXLo,X                ; AB9A
    JSR CheckAnimLastTick       ; AB9D
    BNE B063_ABB1               ; ABA0
    LDA #$02                    ; ABA2
    STA ObjAction,X             ; ABA4
    LDA ObjConvert,X            ; ABA7
    AND #$8F                    ; ABAA
    ORA #$80                    ; ABAC
    STA ObjConvert,X            ; ABAE
B063_ABB1:
    RTS                         ; ABB1
B063_ABB2:
; data region $0C6BB2-$0C6BB2 (table): bank 063 $ABB2: low byte of the handler word $ABBB at +0 of action record $ABB2 (object type 22, group 0, set 0, action 2: entry 2 of action list $AB56), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $ABB3 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $ABBB runs), so this byte is really read; it is also the discarded read after the RTS at $ABB1, which is why its own flag proves nothing
    .addr B063_ABBB             ; ABB2
    .byte $80,$01,$00,$00,$00,$00,$8E
B063_ABBB:
    LDA #$B0                    ; ABBB
    STA ObjAccelXFrac,X         ; ABBD
    LDA #$FF                    ; ABC0
    STA ObjAccelXLo,X           ; ABC2
    STA ObjAccelXHi,X           ; ABC5
    LDA ObjXHi,X                ; ABC8
    BEQ B063_ABD0               ; ABCB
    JSR ClearObject             ; ABCD
B063_ABD0:
    RTS                         ; ABD0
B063_ABD1:
; data region $0C6BD1-$0C6BD1 (table): bank 063 $ABD1: low byte of the handler word $ABDA at +0 of action record $ABD1 (object type 22, group 0, set 0, action 3: entry 3 of action list $AB56), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $ABD2 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $ABDA runs), so this byte is really read; it is also the discarded read after the RTS at $ABD0, which is why its own flag proves nothing
    .addr B063_ABDA             ; ABD1
    .byte $10,$01,$00,$00,$00,$00,$8F
B063_ABDA:
    LDA #$B0                    ; ABDA
    STA ObjAccelXFrac,X         ; ABDC
    LDA #$FF                    ; ABDF
    STA ObjAccelXLo,X           ; ABE1
    STA ObjAccelXHi,X           ; ABE4
    LDA ObjXLo,X                ; ABE7
    CMP #$80                    ; ABEA
    BCS B063_ABFD               ; ABEC
    LDA #$04                    ; ABEE
    STA ObjAction,X             ; ABF0
    LDA ObjConvert,X            ; ABF3
    AND #$8F                    ; ABF6
    ORA #$80                    ; ABF8
    STA ObjConvert,X            ; ABFA
B063_ABFD:
    RTS                         ; ABFD
B063_ABFE:
; data region $0C6BFE-$0C6BFE (table): bank 063 $ABFE: low byte of the handler word $AC07 at +0 of action record $ABFE (object type 22, group 0, set 0, action 4: entry 4 of action list $AB56), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $ABFF at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AC07 runs), so this byte is really read; it is also the discarded read after the RTS at $ABFD, which is why its own flag proves nothing
    .addr B063_AC07             ; ABFE
    .byte $80,$01,$00,$00,$00,$00,$8F
B063_AC07:
    LDA #$80                    ; AC07
    STA ObjXLo,X                ; AC09
    JSR CheckAnimLastTick       ; AC0C
    BNE B063_AC20               ; AC0F
    LDA #$05                    ; AC11
    STA ObjAction,X             ; AC13
    LDA ObjConvert,X            ; AC16
    AND #$8F                    ; AC19
    ORA #$80                    ; AC1B
    STA ObjConvert,X            ; AC1D
B063_AC20:
    RTS                         ; AC20
B063_AC21:
; data region $0C6C21-$0C6C21 (table): bank 063 $AC21: low byte of the handler word $AC2A at +0 of action record $AC21 (object type 22, group 0, set 0, action 5: entry 5 of action list $AB56), read by EVTCVTFun $EA4C (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $AC22 at $EA52; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $AC2A runs), so this byte is really read; it is also the discarded read after the RTS at $AC20, which is why its own flag proves nothing
    .addr B063_AC2A             ; AC21
    .byte $10,$01,$00,$00,$00,$00,$8F
B063_AC2A:
    LDA #$50                    ; AC2A
    STA ObjAccelXFrac,X         ; AC2C
    LDA #$00                    ; AC2F
    STA ObjAccelXLo,X           ; AC31
    STA ObjAccelXHi,X           ; AC34
    LDA ObjXHi,X                ; AC37
    BEQ B063_AC44               ; AC3A
    JSR ClearObject             ; AC3C
    LDA #$40                    ; AC3F
    JSR SetStateMajor           ; AC41
B063_AC44:
    RTS                         ; AC44
B063_AC45:
; data region $0C6C45-$0C6C45 (table): bank 063 $AC45: low byte of entry 0 (word $AC47, the set list) of the group list $AC45 of object type 23 (type table $A001 entry 23), read by EVTCVTFun $EA1A (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $AC46 at $EA1F, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $AC44, so its own flag proves nothing
    .addr B063_AC47             ; AC45
B063_AC47:
    .addr B063_AC49             ; AC47
B063_AC49:
    .addr B063_AC4B             ; AC49
B063_AC4B:
    .addr B063_AC54             ; AC4B
    .byte $80,$01,$00,$00,$00,$00,$11
B063_AC54:
    LDA PauseState              ; AC54
    BNE B063_AC5C               ; AC56
    JSR ClearObject             ; AC58
    RTS                         ; AC5B
B063_AC5C:
    LDA #$80                    ; AC5C
    STA ObjMoveMask,X           ; AC5E
    LDA #$68                    ; AC61
    STA ObjDispY,X              ; AC63
    LDA #$80                    ; AC66
    STA ObjDispX,X              ; AC68
    LDA ObjFrame,X              ; AC6B
    CMP #$FF                    ; AC6E
    BEQ B063_AC76               ; AC70
    LDA #$80                    ; AC72
    STA PauseState              ; AC74
B063_AC76:
    RTS                         ; AC76
B063_AC77:
; data region $0C6C77-$0C6C77 (unused): bank 063 $AC77: low byte of the word $AC79 at $AC77, the group list of object type 24 ($18), whose other bytes and tables are noted at $AC78: named only by entry 24 (word at $A031, noted as unused) of the type table $A001, and no object of type 24 is ever created (see the note at $A031), so EVTCVTFun ($EA1A) never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $AC77 anywhere else and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $AC76
    .byte $79
; data region $0C6C78-$0C6CB0 (unused): the object tables of type 24 ($18), which is never created (see $A031): the high byte of its set list word $AC79, the subset list $AC79 ($AC7B), the action list $AC7B ($AC81, $AC95, $ACED), the action-0 record $AC81 (handler $AC8B, ticks $10, count 2, flags, frames $12,$13), its handler $AC8B (STX $05B4, JSR $BB4C, JSR $BBD5, RTS) and the action-1 record $AC95 (handler $ACB1, ticks $10, count $14, frames $14/$15 ten times)
    .byte $AC,$7B,$AC,$81,$AC,$95,$AC,$ED,$AC,$8B,$AC,$10,$02,$00,$01,$00
    .byte $00,$12,$13,$8E,$B4,$05,$20,$4C,$BB,$20,$D5,$BB,$60,$B1,$AC,$10
    .byte $14,$00,$00,$00,$00,$14,$15,$14,$15,$14,$15,$14,$15,$14,$15,$14
    .byte $15,$14,$15,$14,$15,$14,$15,$14,$15,$AC,$B0,$05,$B9,$A8,$08,$9D
    .byte $A8,$08,$B9,$C0,$08,$9D,$C0,$08,$B9,$60,$08,$38,$E9,$08,$9D,$60
    .byte $08,$B9,$78,$08,$9D,$78,$08
; data region $0C6CCF-$0C6D08 (unused): more of the never-created type 24: the end of the action-1 handler $ACB1 (LDA $0580, BEQ $ACD8, JSR $EABB, RTS; $ACD8 JSR $EE94, BNE, action 2 with conversion, RTS $ACEC; its first bytes $ACB1-$ACCE are identified as a copy of other code) and the action-2 record $ACED (handler $AD09, ticks $08, count $14, frames $16/$15 ten times)
    .byte $AD,$80,$05,$F0,$04,$20,$BB,$EA,$60,$20,$94,$EE,$D0,$0F,$A9,$02
    .byte $9D,$18,$08,$BD,$28,$0A,$29,$8F,$09,$80,$9D,$28,$0A,$60,$09,$AD
    .byte $08,$14,$00,$00,$00,$00,$16,$15,$16,$15,$16,$15,$16,$15,$16,$15
    .byte $16,$15,$16,$15,$16,$15,$16,$15,$16,$15,$AC,$B0,$05,$B9,$A8,$08
    .byte $9D,$A8,$08,$B9,$C0,$08,$9D,$C0,$08,$B9,$60,$08,$38,$E9,$08,$9D
    .byte $60,$08,$B9,$78,$08,$9D,$78,$08
; data region $0C6D27-$0C6D47 (unused): the end of the action-2 handler $AD09 of the never-created type 24: LDA $0580, BEQ $AD30, JSR $EABB, RTS; $AD30 JSR $EE94, BNE $AD47, TXA, PHA, LDX $05B1, JSR $B8B2, PLA, TAX, LDA #$FF, STA $0580, JSR $EABB, RTS (its first bytes $AD09-$AD26 are identified as a copy of other code)
    .byte $AD,$80,$05,$F0,$04,$20,$BB,$EA,$60,$20,$94,$EE,$D0,$12,$8A,$48
    .byte $AE,$B1,$05,$20,$B2,$B8,$68,$AA,$A9,$FF,$8D,$80,$05,$20,$BB,$EA
    .byte $60
SpawnType02:
; type 2 at X $FF, Y $C4 in slots 1-7 (when the type 1 object leaves at X $E0)
    LDA #$02                    ; AD48
    STA SpawnType               ; AD4A
    LDA #$00                    ; AD4D
    STA SpawnAction             ; AD4F
    LDA #$00                    ; AD52
    STA SpawnSpriteAttr         ; AD54
    LDA #$00                    ; AD57
    STA SpawnHitClass           ; AD59
    LDA #$00                    ; AD5C
    STA SpawnXHi                ; AD5E
    STA SpawnYHi                ; AD61
    LDA #$FF                    ; AD64
    STA SpawnX                  ; AD66
    LDA #$C4                    ; AD69
    STA SpawnY                  ; AD6B
    LDA #$00                    ; AD6E
    STA SpawnAnimSet            ; AD70
    LDA #$00                    ; AD73
    STA SpawnAngle              ; AD75
    LDA #$00                    ; AD78
    STA SpawnFlags              ; AD7A
    LDA #$FF                    ; AD7D
    STA SpawnHealth             ; AD7F
    LDA #$00                    ; AD82
    STA SpawnDamage             ; AD84
    LDA #$06                    ; AD87
    STA SpawnProBank            ; AD89
    LDA #$02                    ; AD8C
    STA SpawnFrameBank          ; AD8E
    LDA #$00                    ; AD91
    STA SpawnByte15             ; AD93
    LDA #$02                    ; AD96
    STA $04                     ; AD98
    LDA #$0E                    ; AD9A
    STA $05                     ; AD9C
    JSR SpawnObjectSlots1to7    ; AD9E
    RTS                         ; ADA1
SetObjectFixedFrame:
; EVTConvert bit 4 (EVTActFun stops stepping the animation), frame $0968 = $05AF
    LDA ObjConvert,X            ; ADA2
    ORA #$10                    ; ADA5
    STA ObjConvert,X            ; ADA7
    LDA CurrentStage            ; ADAA
    STA ObjAnimFrame,X          ; ADAD
    RTS                         ; ADB0
MoveObjectByPad:
; StopObjectX; unless $0580: Left gives X speed -2 down to X $10, Right +2 up to X $F0
    JSR StopObjectX             ; ADB1
    LDA BouncerLost             ; ADB4
    BNE B063_ADC5               ; ADB7
    LDA PadHeld                 ; ADB9
    AND #$02                    ; ADBB
    BNE B063_ADC6               ; ADBD
    LDA PadHeld                 ; ADBF
    AND #$01                    ; ADC1
    BNE B063_ADE3               ; ADC3
B063_ADC5:
    RTS                         ; ADC5
B063_ADC6:
    LDA ObjXLo,X                ; ADC6
    CMP #$10                    ; ADC9
    BCC B063_ADDD               ; ADCB
    LDA #$FF                    ; ADCD
    STA ObjSpeedXHi,X           ; ADCF
    LDA #$FE                    ; ADD2
    STA ObjSpeedXLo,X           ; ADD4
    LDA #$00                    ; ADD7
    STA ObjSpeedXFrac,X         ; ADD9
    RTS                         ; ADDC
B063_ADDD:
    LDA #$10                    ; ADDD
    STA ObjXLo,X                ; ADDF
    RTS                         ; ADE2
B063_ADE3:
    LDA ObjXLo,X                ; ADE3
    CMP #$F0                    ; ADE6
    BCS B063_ADFA               ; ADE8
    LDA #$00                    ; ADEA
    STA ObjSpeedXHi,X           ; ADEC
    LDA #$02                    ; ADEF
    STA ObjSpeedXLo,X           ; ADF1
    LDA #$00                    ; ADF4
    STA ObjSpeedXFrac,X         ; ADF6
    RTS                         ; ADF9
B063_ADFA:
    LDA #$F0                    ; ADFA
    STA ObjXLo,X                ; ADFC
    RTS                         ; ADFF
SetObjectSpeedFromTableX2:
; speed pair $00 from the table at $C091 + $00 * 32, both doubled, into the Y and X speed of object X; Y - 8
    ASL $00                     ; AE00
    ASL $00                     ; AE02
    ASL $00                     ; AE04
    LDA $00                     ; AE06
    CLC                         ; AE08
    ADC #$24                    ; AE09
    STA $00                     ; AE0B
    LDA #$00                    ; AE0D
    STA $01                     ; AE0F
    ASL $00                     ; AE11
    ROL $01                     ; AE13
    ASL $00                     ; AE15
    ROL $01                     ; AE17
    LDA $00                     ; AE19
    CLC                         ; AE1B
    ADC #$01                    ; AE1C
    STA $00                     ; AE1E
    LDA $01                     ; AE20
    ADC #$C0                    ; AE22
    STA $01                     ; AE24
    LDY #$00                    ; AE26
    LDA ($00),Y                 ; AE28
    INY                         ; AE2A
    STA $06                     ; AE2B
    LDA ($00),Y                 ; AE2D
    INY                         ; AE2F
    STA $07                     ; AE30
    LDA ($00),Y                 ; AE32
    INY                         ; AE34
    STA $04                     ; AE35
    LDA ($00),Y                 ; AE37
    STA $05                     ; AE39
    LDA #$00                    ; AE3B
    STA $01                     ; AE3D
    STA $00                     ; AE3F
    LDA $05                     ; AE41
    CMP #$80                    ; AE43
    BCC B063_AE4B               ; AE45
    LDA #$FF                    ; AE47
    STA $00                     ; AE49
B063_AE4B:
    LDA $07                     ; AE4B
    CMP #$80                    ; AE4D
    BCC B063_AE55               ; AE4F
    LDA #$FF                    ; AE51
    STA $01                     ; AE53
B063_AE55:
    ASL $06                     ; AE55
    ROL $07                     ; AE57
    ASL $04                     ; AE59
    ROL $05                     ; AE5B
    LDA $00                     ; AE5D
    STA ObjSpeedXHi,X           ; AE5F
    LDA $05                     ; AE62
    STA ObjSpeedXLo,X           ; AE64
    LDA $04                     ; AE67
    STA ObjSpeedXFrac,X         ; AE69
    LDA $01                     ; AE6C
    STA ObjSpeedYHi,X           ; AE6E
    LDA $07                     ; AE71
    STA ObjSpeedYLo,X           ; AE73
    LDA $06                     ; AE76
    STA ObjSpeedYFrac,X         ; AE78
    LDA ObjYLo,X                ; AE7B
    SEC                         ; AE7E
    SBC #$08                    ; AE7F
    STA ObjYLo,X                ; AE81
    RTS                         ; AE84
SetObjectSpeedFromTable:
; speed pair $00 from the table at $C091 + $00 * 32 into the Y speed $0998/$09B0/$09C8 and X speed $09E0/$09F8/$0A10
    ASL $00                     ; AE85
    ASL $00                     ; AE87
    ASL $00                     ; AE89
    LDA $00                     ; AE8B
    CLC                         ; AE8D
    ADC #$24                    ; AE8E
    STA $00                     ; AE90
    LDA #$00                    ; AE92
    STA $01                     ; AE94
    ASL $00                     ; AE96
    ROL $01                     ; AE98
    ASL $00                     ; AE9A
    ROL $01                     ; AE9C
    LDA $00                     ; AE9E
    CLC                         ; AEA0
    ADC #$01                    ; AEA1
    STA $00                     ; AEA3
    LDA $01                     ; AEA5
    ADC #$C0                    ; AEA7
    STA $01                     ; AEA9
    LDY #$00                    ; AEAB
    LDA ($00),Y                 ; AEAD
    INY                         ; AEAF
    STA $06                     ; AEB0
    LDA ($00),Y                 ; AEB2
    INY                         ; AEB4
    STA $07                     ; AEB5
    LDA ($00),Y                 ; AEB7
    INY                         ; AEB9
    STA $04                     ; AEBA
    LDA ($00),Y                 ; AEBC
    STA $05                     ; AEBE
    LDA #$00                    ; AEC0
    STA $01                     ; AEC2
    STA $00                     ; AEC4
    LDA $05                     ; AEC6
    CMP #$80                    ; AEC8
    BCC B063_AED0               ; AECA
    LDA #$FF                    ; AECC
    STA $00                     ; AECE
B063_AED0:
    LDA $07                     ; AED0
    CMP #$80                    ; AED2
    BCC B063_AEDA               ; AED4
    LDA #$FF                    ; AED6
    STA $01                     ; AED8
B063_AEDA:
    LDA $00                     ; AEDA
    STA ObjSpeedXHi,X           ; AEDC
    LDA $05                     ; AEDF
    STA ObjSpeedXLo,X           ; AEE1
    LDA $04                     ; AEE4
    STA ObjSpeedXFrac,X         ; AEE6
    LDA $01                     ; AEE9
    STA ObjSpeedYHi,X           ; AEEB
    LDA $07                     ; AEEE
    STA ObjSpeedYLo,X           ; AEF0
    LDA $06                     ; AEF3
    STA ObjSpeedYFrac,X         ; AEF5
    RTS                         ; AEF8
BounceObjectAtEdges:
; ReverseObjectY when Y < $10, ReverseObjectX when X < $10 or X >= $F0
    LDA ObjYLo,X                ; AEF9
    CMP #$10                    ; AEFC
    BCS B063_AF03               ; AEFE
    JSR ReverseObjectY          ; AF00
B063_AF03:
    LDA ObjXLo,X                ; AF03
    CMP #$10                    ; AF06
    BCS B063_AF0E               ; AF08
    JSR ReverseObjectX          ; AF0A
    RTS                         ; AF0D
B063_AF0E:
    LDA ObjXLo,X                ; AF0E
    CMP #$F0                    ; AF11
    BCC B063_AF18               ; AF13
    JSR ReverseObjectX          ; AF15
B063_AF18:
    RTS                         ; AF18
ReverseObjectY:
; negates the Y speed $0998/$09B0/$09C8
    LDA ObjSpeedYHi,X           ; AF19
    EOR #$FF                    ; AF1C
    STA ObjSpeedYHi,X           ; AF1E
    LDA ObjSpeedYLo,X           ; AF21
    EOR #$FF                    ; AF24
    STA ObjSpeedYLo,X           ; AF26
    LDA ObjSpeedYFrac,X         ; AF29
    EOR #$FF                    ; AF2C
    CLC                         ; AF2E
    ADC #$01                    ; AF2F
    STA ObjSpeedYFrac,X         ; AF31
    RTS                         ; AF34
AddObjectSpeedDown:
; Y speed + $10 (in 1/256 px)
    LDA ObjSpeedYFrac,X         ; AF35
    CLC                         ; AF38
    ADC #$10                    ; AF39
    STA ObjSpeedYFrac,X         ; AF3B
    LDA ObjSpeedYLo,X           ; AF3E
    ADC #$00                    ; AF41
    STA ObjSpeedYLo,X           ; AF43
    LDA ObjSpeedYHi,X           ; AF46
    ADC #$00                    ; AF49
    STA ObjSpeedYHi,X           ; AF4B
    RTS                         ; AF4E
ReverseObjectX:
; negates the X speed $09E0/$09F8/$0A10
    LDA ObjSpeedXHi,X           ; AF4F
    EOR #$FF                    ; AF52
    STA ObjSpeedXHi,X           ; AF54
    LDA ObjSpeedXLo,X           ; AF57
    EOR #$FF                    ; AF5A
    STA ObjSpeedXLo,X           ; AF5C
    LDA ObjSpeedXFrac,X         ; AF5F
    EOR #$FF                    ; AF62
    CLC                         ; AF64
    ADC #$01                    ; AF65
    STA ObjSpeedXFrac,X         ; AF67
    RTS                         ; AF6A
SlowObjectX:
; X speed $10 (1/256 px) towards 0
    LDA ObjSpeedXHi,X           ; AF6B
    BNE B063_AF8A               ; AF6E
    LDA ObjSpeedXFrac,X         ; AF70
    SEC                         ; AF73
    SBC #$10                    ; AF74
    STA ObjSpeedXFrac,X         ; AF76
    LDA ObjSpeedXLo,X           ; AF79
    SBC #$00                    ; AF7C
    STA ObjSpeedXLo,X           ; AF7E
    LDA ObjSpeedXHi,X           ; AF81
    SBC #$00                    ; AF84
    STA ObjSpeedXHi,X           ; AF86
    RTS                         ; AF89
B063_AF8A:
    LDA ObjSpeedXFrac,X         ; AF8A
    CLC                         ; AF8D
    ADC #$10                    ; AF8E
    STA ObjSpeedXFrac,X         ; AF90
    LDA ObjSpeedXLo,X           ; AF93
    ADC #$00                    ; AF96
    STA ObjSpeedXLo,X           ; AF98
    LDA ObjSpeedXHi,X           ; AF9B
    ADC #$00                    ; AF9E
    STA ObjSpeedXHi,X           ; AFA0
    RTS                         ; AFA3
CheckObjectInArea:
; A = 0 inside Y $20-$5F and X $10-$EF; otherwise flips the action's vertical (FlipActionBit0) or horizontal bit and returns $FF
    LDA ObjYLo,X                ; AFA4
    CMP #$20                    ; AFA7
    BCC FlipActionBit0          ; AFA9
    CMP #$60                    ; AFAB
    BCS FlipActionBit0          ; AFAD
    LDA ObjXLo,X                ; AFAF
    CMP #$10                    ; AFB2
    BCC B063_AFE1               ; AFB4
    CMP #$F0                    ; AFB6
    BCS B063_AFE1               ; AFB8
    LDA #$00                    ; AFBA
    RTS                         ; AFBC
FlipActionBit0:
; action bit 0 toggled, conversion requested, $0571 = random $20-$5F
    LDA ObjAction,X             ; AFBD
    AND #$03                    ; AFC0
    EOR #$01                    ; AFC2
    STA ObjAction,X             ; AFC4
    LDA ObjConvert,X            ; AFC7
    AND #$8F                    ; AFCA
    ORA #$80                    ; AFCC
    STA ObjConvert,X            ; AFCE
    JSR RandomNext              ; AFD1
    LDA RandomSeed              ; AFD4
    AND #$3F                    ; AFD6
    CLC                         ; AFD8
    ADC #$20                    ; AFD9
    STA Type7TurnTimer          ; AFDB
    LDA #$FF                    ; AFDE
    RTS                         ; AFE0
B063_AFE1:
    LDA ObjAction,X             ; AFE1
    AND #$03                    ; AFE4
    EOR #$02                    ; AFE6
    STA ObjAction,X             ; AFE8
    LDA ObjConvert,X            ; AFEB
    AND #$8F                    ; AFEE
    ORA #$80                    ; AFF0
    STA ObjConvert,X            ; AFF2
    JSR RandomNext              ; AFF5
    LDA RandomSeed              ; AFF8
    AND #$3F                    ; AFFA
    CLC                         ; AFFC
    ADC #$20                    ; AFFD
    STA Type7TurnTimer          ; AFFF
    LDA #$FF                    ; B002
    RTS                         ; B004
PlaceObjectAtWindow:
; X and Y from the window record $0C38,X (its record byte $0F)
    LDY ObjInitByte15,X         ; B005
    LDA WindowRecords+1,Y       ; B008
    STA ObjXLo,X                ; B00B
    LDA WindowRecords+2,Y       ; B00E
    STA ObjYLo,X                ; B011
    LDA #$00                    ; B014
    STA ObjXHi,X                ; B016
    STA ObjYHi,X                ; B019
    RTS                         ; B01C
ApplyGravityEvery3rdFrame:
; ClearObjectAccelY; every third call ($0573) Y acceleration $0CE0 = 2
    JSR ClearObjectAccelY       ; B01D
    INC GravityPhase            ; B020
    LDA GravityPhase            ; B023
    CMP #$03                    ; B026
    BCC B063_B03C               ; B028
    LDA #$00                    ; B02A
    STA GravityPhase            ; B02C
    LDA #$00                    ; B02F
    STA ObjAccelYHi,X           ; B031
    STA ObjAccelYLo,X           ; B034
    LDA #$02                    ; B037
    STA ObjAccelYFrac,X         ; B039
B063_B03C:
    RTS                         ; B03C
CheckType5Hit:
; type 5 hit by class 1 (the launched type 4) while $0580 and $0672 are clear: sound $10, $0672 = $FF, DeflectBouncer, action 3; hit by class $0B: ClearObject
    LDA ObjHitBy,X              ; B03D
    AND #$40                    ; B040
    BEQ B063_B057               ; B042
    LDA ObjHitBy,X              ; B044
    AND #$3F                    ; B047
    TAY                         ; B049
    LDA ObjHitClass,Y           ; B04A
    AND #$0F                    ; B04D
    CMP #$01                    ; B04F
    BEQ B063_B058               ; B051
    CMP #$0B                    ; B053
    BEQ B063_B07F               ; B055
B063_B057:
    RTS                         ; B057
B063_B058:
    LDA BouncerLost             ; B058
    BNE B063_B057               ; B05B
    LDA BouncerHitWindow        ; B05D
    BNE B063_B057               ; B060
    LDA #$10                    ; B062
    STA SndRequest              ; B064
    LDA #$FF                    ; B067
    STA BouncerHitWindow        ; B069
    JSR DeflectBouncer          ; B06C
    LDA #$03                    ; B06F
    STA ObjAction,X             ; B071
    LDA ObjConvert,X            ; B074
    AND #$8F                    ; B077
    ORA #$80                    ; B079
    STA ObjConvert,X            ; B07B
    RTS                         ; B07E
B063_B07F:
    JSR ClearObject             ; B07F
    RTS                         ; B082
CheckType7Hit:
; type 7 hit by class 1 outside its cool-down $0C38: cool-down $80, DeflectBouncer
    LDA ObjInitByte15,X         ; B083
    BNE B063_B0A6               ; B086
    LDA ObjHitBy,X              ; B088
    AND #$40                    ; B08B
    BEQ B063_B0A9               ; B08D
    LDA ObjHitBy,X              ; B08F
    AND #$3F                    ; B092
    TAY                         ; B094
    LDA ObjHitClass,Y           ; B095
    AND #$0F                    ; B098
    CMP #$01                    ; B09A
    BNE B063_B0A9               ; B09C
    LDA #$80                    ; B09E
    STA ObjInitByte15,X         ; B0A0
    JSR DeflectBouncer          ; B0A3
B063_B0A6:
    DEC ObjInitByte15,X         ; B0A6
B063_B0A9:
    RTS                         ; B0A9
DeflectBouncer:
; GetAbsDistanceXY between object X and the type 4 object $05B1: the larger gap picks ReverseObjectY + AddObjectSpeedDown or ReverseObjectX + SlowObjectX on it
    LDY BouncerSlot             ; B0AA
    JSR GetAbsDistanceXY        ; B0AD
    LDA $00                     ; B0B0
    CMP $01                     ; B0B2
    BCS B063_B0C4               ; B0B4
    TXA                         ; B0B6
    PHA                         ; B0B7
    LDX BouncerSlot             ; B0B8
    JSR ReverseObjectY          ; B0BB
    JSR AddObjectSpeedDown      ; B0BE
    PLA                         ; B0C1
    TAX                         ; B0C2
    RTS                         ; B0C3
B063_B0C4:
    TXA                         ; B0C4
    PHA                         ; B0C5
    LDX BouncerSlot             ; B0C6
    JSR ReverseObjectX          ; B0C9
    JSR SlowObjectX             ; B0CC
    PLA                         ; B0CF
    TAX                         ; B0D0
    RTS                         ; B0D1
GetAbsDistanceXY:
; $00 = |X of object Y - X of object X|, $01 = the same for Y
    LDA ObjXLo,Y                ; B0D2
    SEC                         ; B0D5
    SBC ObjXLo,X                ; B0D6
    STA $00                     ; B0D9
    BCS B063_B0E4               ; B0DB
    EOR #$FF                    ; B0DD
    CLC                         ; B0DF
    ADC #$01                    ; B0E0
    STA $00                     ; B0E2
B063_B0E4:
    LDA ObjYLo,Y                ; B0E4
    SEC                         ; B0E7
    SBC ObjYLo,X                ; B0E8
    STA $01                     ; B0EB
    BCS B063_B0F6               ; B0ED
    EOR #$FF                    ; B0EF
    CLC                         ; B0F1
    ADC #$01                    ; B0F2
    STA $01                     ; B0F4
B063_B0F6:
    RTS                         ; B0F6
EmptyBouncerStep:
; RTS only (called from the flying type 4 handler)
    RTS                         ; B0F7
CheckType8Hit:
; type 8 hit by class 1 while $0580 and $0673 are clear: window count $0682 - 1 and SpawnType08ActionPlus12; at the last one the window is freed ($067F = 0), RestoreWindowBlock, action + 12
    LDA ObjHitBy,X              ; B0F8
    AND #$40                    ; B0FB
    BEQ B063_B10E               ; B0FD
    LDA ObjHitBy,X              ; B0FF
    AND #$3F                    ; B102
    TAY                         ; B104
    LDA ObjHitClass,Y           ; B105
    AND #$0F                    ; B108
    CMP #$01                    ; B10A
    BEQ B063_B10F               ; B10C
B063_B10E:
    RTS                         ; B10E
B063_B10F:
    LDA BouncerLost             ; B10F
    BNE B063_B10E               ; B112
    LDA CarriedObject           ; B114
    BNE B063_B10E               ; B117
    LDY ObjInitByte15,X         ; B119
    LDA WindowRecords+3,Y       ; B11C
    CMP #$01                    ; B11F
    BEQ B063_B130               ; B121
    LDA WindowRecords+3,Y       ; B123
    SEC                         ; B126
    SBC #$01                    ; B127
    STA WindowRecords+3,Y       ; B129
    JSR SpawnType08ActionPlus12 ; B12C
    RTS                         ; B12F
B063_B130:
    LDA #$00                    ; B130
    STA WindowRecords,Y         ; B132
    STA WindowRecords+3,Y       ; B135
    JSR RestoreWindowBlock      ; B138
    LDA ObjAction,X             ; B13B
    CLC                         ; B13E
    ADC #$0C                    ; B13F
    STA ObjAction,X             ; B141
    LDA ObjConvert,X            ; B144
    AND #$8F                    ; B147
    ORA #$80                    ; B149
    STA ObjConvert,X            ; B14B
    RTS                         ; B14E
PlaceObjectBesideObject05B1:
; X = object $05B1's X + 8, Y = its Y
    LDY BouncerSlot             ; B14F
    LDA ObjXLo,Y                ; B152
    CLC                         ; B155
    ADC #$08                    ; B156
    STA ObjXLo,X                ; B158
    LDA ObjYLo,Y                ; B15B
    STA ObjYLo,X                ; B15E
    LDA #$00                    ; B161
    STA ObjXHi,X                ; B163
    STA ObjYHi,X                ; B166
    RTS                         ; B169
LaunchObjectYUpRight:
; object Y: Y speed -$EC (1/256 px), X speed +$61, Y acceleration 8
    LDA #$FF                    ; B16A
    STA ObjSpeedYHi,Y           ; B16C
    LDA #$FF                    ; B16F
    STA ObjSpeedYLo,Y           ; B171
    LDA #$14                    ; B174
    STA ObjSpeedYFrac,Y         ; B176
    LDA #$00                    ; B179
    STA ObjSpeedXHi,Y           ; B17B
    STA ObjSpeedXLo,Y           ; B17E
    LDA #$61                    ; B181
    STA ObjSpeedXFrac,Y         ; B183
    LDA #$00                    ; B186
    STA ObjAccelYHi,Y           ; B188
    STA ObjAccelYLo,Y           ; B18B
    LDA #$08                    ; B18E
    STA ObjAccelYFrac,Y         ; B190
    RTS                         ; B193
ClearObjectBelowE0:
; ClearObject once Y >= $E0
    LDA ObjYLo,X                ; B194
    CMP #$E0                    ; B197
    BCC B063_B19E               ; B199
    JSR ClearObject             ; B19B
B063_B19E:
    RTS                         ; B19E
DropCarriedObject:
; if $0673 holds an object (bit 7 + slot): its action + 12, LaunchObjectYUpRight, $0673 = 0, AddScorePoints5, EndStageIfNoState4UpWindows
    LDA CarriedObject           ; B19F
    BEQ B063_B1C8               ; B1A2
    AND #$7F                    ; B1A4
    TAY                         ; B1A6
    LDA ObjAction,Y             ; B1A7
    CLC                         ; B1AA
    ADC #$0C                    ; B1AB
    STA ObjAction,Y             ; B1AD
    LDA ObjConvert,Y            ; B1B0
    AND #$8F                    ; B1B3
    ORA #$A0                    ; B1B5
    STA ObjConvert,Y            ; B1B7
    JSR LaunchObjectYUpRight    ; B1BA
    LDA #$00                    ; B1BD
    STA CarriedObject           ; B1BF
    JSR AddScorePoints5         ; B1C2
    JSR EndStageIfNoState4UpWindows; B1C5
B063_B1C8:
    RTS                         ; B1C8
SpawnType08ActionPlus12:
; type 8 with the action of object X + 12, slots 8-23
    LDA ObjAction,X             ; B1C9
    CLC                         ; B1CC
    ADC #$0C                    ; B1CD
    STA SpawnAction             ; B1CF
    LDA #$08                    ; B1D2
    STA SpawnType               ; B1D4
    LDA #$68                    ; B1D7
    STA SpawnSpriteAttr         ; B1D9
    LDA #$00                    ; B1DC
    STA SpawnHitClass           ; B1DE
    LDA #$00                    ; B1E1
    STA SpawnByte15             ; B1E3
    LDA #$00                    ; B1E6
    STA SpawnAnimSet            ; B1E8
    LDA #$00                    ; B1EB
    STA SpawnAngle              ; B1ED
    LDA #$00                    ; B1F0
    STA SpawnFlags              ; B1F2
    LDA #$FF                    ; B1F5
    STA SpawnHealth             ; B1F7
    LDA #$00                    ; B1FA
    STA SpawnDamage             ; B1FC
    LDA #$06                    ; B1FF
    STA SpawnProBank            ; B201
    LDA #$02                    ; B204
    STA SpawnFrameBank          ; B206
    LDA #$02                    ; B209
    STA $04                     ; B20B
    LDA #$0E                    ; B20D
    STA $05                     ; B20F
    JSR SpawnObjectSlots8to23   ; B211
    RTS                         ; B214
SpawnRandomItemAtObject:
; RandomNext picks one of SpawnType09/0A/0B/0C/0D/0EAtObject or none (0C and 0D only while $0576 and $0577 are clear)
    JSR RandomNext              ; B215
    LDA RandomSeed              ; B218
    AND #$03                    ; B21A
    BEQ B063_B247               ; B21C
    LDA RandomSeed              ; B21E
    AND #$07                    ; B220
    CMP #$07                    ; B222
    BEQ B063_B23F               ; B224
    CMP #$06                    ; B226
    BEQ B063_B243               ; B228
    LDA RandomSeed              ; B22A
    AND #$7F                    ; B22C
    CMP #$45                    ; B22E
    BEQ B063_B24B               ; B230
    CMP #$51                    ; B232
    BEQ B063_B259               ; B234
    LDA RandomSeed              ; B236
    AND #$F0                    ; B238
    CMP #$60                    ; B23A
    BEQ B063_B267               ; B23C
B063_B23E:
    RTS                         ; B23E
B063_B23F:
    JSR SpawnType09AtObject     ; B23F
    RTS                         ; B242
B063_B243:
    JSR SpawnType0AAtObject     ; B243
    RTS                         ; B246
B063_B247:
    JSR SpawnType0BAtObject     ; B247
    RTS                         ; B24A
B063_B24B:
    LDA Item0DTaken             ; B24B
    BNE B063_B23E               ; B24E
    LDA Item0CTaken             ; B250
    BNE B063_B23E               ; B253
    JSR SpawnType0CAtObject     ; B255
    RTS                         ; B258
B063_B259:
    LDA Item0DTaken             ; B259
    BNE B063_B23E               ; B25C
    LDA Item0CTaken             ; B25E
    BNE B063_B23E               ; B261
    JSR SpawnType0DAtObject     ; B263
    RTS                         ; B266
B063_B267:
    JSR SpawnType0EAtObject     ; B267
    RTS                         ; B26A
SpawnType09AtObject:
; type 9, hit class 4, SpawnAtObject
    LDA #$09                    ; B26B
    STA SpawnType               ; B26D
    LDA #$04                    ; B270
    STA SpawnHitClass           ; B272
SpawnAtObject:
; the type and hit class set by the caller, at the position of object X, slots 1-7
    LDA #$00                    ; B275
    STA SpawnXHi                ; B277
    STA SpawnYHi                ; B27A
    LDA ObjXLo,X                ; B27D
    STA SpawnX                  ; B280
    LDA ObjYLo,X                ; B283
    STA SpawnY                  ; B286
    LDA #$00                    ; B289
    STA SpawnAction             ; B28B
    LDA #$28                    ; B28E
    STA SpawnSpriteAttr         ; B290
    LDA #$00                    ; B293
    STA SpawnByte15             ; B295
    LDA #$00                    ; B298
    STA SpawnAnimSet            ; B29A
    LDA #$00                    ; B29D
    STA SpawnAngle              ; B29F
    LDA #$00                    ; B2A2
    STA SpawnFlags              ; B2A4
    LDA #$FF                    ; B2A7
    STA SpawnHealth             ; B2A9
    LDA #$00                    ; B2AC
    STA SpawnDamage             ; B2AE
    LDA #$06                    ; B2B1
    STA SpawnProBank            ; B2B3
    LDA #$02                    ; B2B6
    STA SpawnFrameBank          ; B2B8
    LDA #$02                    ; B2BB
    STA $04                     ; B2BD
    LDA #$0E                    ; B2BF
    STA $05                     ; B2C1
    JSR SpawnObjectSlots1to7    ; B2C3
    RTS                         ; B2C6
SpawnType0AAtObject:
; type $0A, hit class 5
    LDA #$0A                    ; B2C7
    STA SpawnType               ; B2C9
    LDA #$05                    ; B2CC
    STA SpawnHitClass           ; B2CE
    JSR SpawnAtObject           ; B2D1
    RTS                         ; B2D4
SpawnType0BAtObject:
; type $0B, hit class 6
    LDA #$0B                    ; B2D5
    STA SpawnType               ; B2D7
    LDA #$06                    ; B2DA
    STA SpawnHitClass           ; B2DC
    JSR SpawnAtObject           ; B2DF
    RTS                         ; B2E2
SpawnType0CAtObject:
; type $0C, hit class $0C
    LDA #$0C                    ; B2E3
    STA SpawnType               ; B2E5
    LDA #$0C                    ; B2E8
    STA SpawnHitClass           ; B2EA
    JSR SpawnAtObject           ; B2ED
    RTS                         ; B2F0
SpawnType0DAtObject:
; type $0D, hit class 8
    LDA #$0D                    ; B2F1
    STA SpawnType               ; B2F3
    LDA #$08                    ; B2F6
    STA SpawnHitClass           ; B2F8
    JSR SpawnAtObject           ; B2FB
    RTS                         ; B2FE
SpawnType0EAtObject:
; type $0E, hit class $0D
    LDA #$0E                    ; B2FF
    STA SpawnType               ; B301
    LDA #$0D                    ; B304
    STA SpawnHitClass           ; B306
    JSR SpawnAtObject           ; B309
    RTS                         ; B30C
ClearObjectBelowE0Alt:
; the same code again
    LDA ObjYLo,X                ; B30D
    CMP #$E0                    ; B310
    BCC B063_B317               ; B312
    JSR ClearObject             ; B314
B063_B317:
    RTS                         ; B317
CheckType09Hit:
; type 9 hit by class 2 (the pad-moved type 3) while $0580 is clear: sound $14, $B5BF, ClearObject
    LDA BouncerLost             ; B318
    BNE B063_B33E               ; B31B
    LDA ObjHitBy,X              ; B31D
    AND #$40                    ; B320
    BEQ B063_B33E               ; B322
    LDA ObjHitBy,X              ; B324
    AND #$3F                    ; B327
    TAY                         ; B329
    LDA ObjHitClass,Y           ; B32A
    AND #$0F                    ; B32D
    CMP #$02                    ; B32F
    BNE B063_B33E               ; B331
    LDA #$14                    ; B333
    STA SndRequest              ; B335
    JSR AddScorePoints8         ; B338
    JSR ClearObject             ; B33B
B063_B33E:
    RTS                         ; B33E
CheckType0AHit:
; type $0A hit by class 2: sound $14, AddScorePoints5, ClearObject
    LDA BouncerLost             ; B33F
    BNE B063_B365               ; B342
    LDA ObjHitBy,X              ; B344
    AND #$40                    ; B347
    BEQ B063_B365               ; B349
    LDA ObjHitBy,X              ; B34B
    AND #$3F                    ; B34E
    TAY                         ; B350
    LDA ObjHitClass,Y           ; B351
    AND #$0F                    ; B354
    CMP #$02                    ; B356
    BNE B063_B365               ; B358
    LDA #$14                    ; B35A
    STA SndRequest              ; B35C
    JSR AddScorePoints5         ; B35F
    JSR ClearObject             ; B362
B063_B365:
    RTS                         ; B365
CheckType0BHit:
; type $0B hit by class 2: sound $14, AddScorePoints2, ClearObject
    LDA BouncerLost             ; B366
    BNE B063_B38C               ; B369
    LDA ObjHitBy,X              ; B36B
    AND #$40                    ; B36E
    BEQ B063_B38C               ; B370
    LDA ObjHitBy,X              ; B372
    AND #$3F                    ; B375
    TAY                         ; B377
    LDA ObjHitClass,Y           ; B378
    AND #$0F                    ; B37B
    CMP #$02                    ; B37D
    BNE B063_B38C               ; B37F
    LDA #$14                    ; B381
    STA SndRequest              ; B383
    JSR AddScorePoints2         ; B386
    JSR ClearObject             ; B389
B063_B38C:
    RTS                         ; B38C
CheckType0CHit:
; type $0C hit by class 2 while $0580 is clear: sound $14, SpawnType11Action0, $0577 = $FF, ClearObject, AddScorePoints10 (called by the type $0C handler at $A878)
    LDA BouncerLost             ; B38D
    BNE B063_B3BB               ; B390
    LDA ObjHitBy,X              ; B392
    AND #$40                    ; B395
    BEQ B063_B3BB               ; B397
    LDA ObjHitBy,X              ; B399
    AND #$3F                    ; B39C
    TAY                         ; B39E
    LDA ObjHitClass,Y           ; B39F
    AND #$0F                    ; B3A2
    CMP #$02                    ; B3A4
    BNE B063_B3BB               ; B3A6
    LDA #$14                    ; B3A8
    STA SndRequest              ; B3AA
    JSR SpawnType11Action0      ; B3AD
    LDA #$FF                    ; B3B0
    STA Item0CTaken             ; B3B2
    JSR ClearObject             ; B3B5
    JSR AddScorePoints10        ; B3B8
B063_B3BB:
    RTS                         ; B3BB
CheckType0DHit:
; type $0D hit by class 2: sound $14, $0576 = $FF and other effects, ClearObject
    LDA BouncerLost             ; B3BC
    BNE B063_B3ED               ; B3BF
    LDA ObjHitBy,X              ; B3C1
    AND #$40                    ; B3C4
    BEQ B063_B3ED               ; B3C6
    LDA ObjHitBy,X              ; B3C8
    AND #$3F                    ; B3CB
    TAY                         ; B3CD
    LDA ObjHitClass,Y           ; B3CE
    AND #$0F                    ; B3D1
    CMP #$02                    ; B3D3
    BNE B063_B3ED               ; B3D5
    LDA #$14                    ; B3D7
    STA SndRequest              ; B3D9
    JSR SpawnType0F             ; B3DC
    LDA #$FF                    ; B3DF
    STA Item0DTaken             ; B3E1
    JSR SpawnType10             ; B3E4
    JSR ClearObject             ; B3E7
    JSR AddScorePoints10        ; B3EA
B063_B3ED:
    RTS                         ; B3ED
CheckType0EHit:
; type $0E hit by class 2: sound $14, the type 3 object $05B0 to action 5, ClearObject, AddScorePoints5
    LDA BouncerLost             ; B3EE
    BNE B063_B426               ; B3F1
    LDA ObjHitBy,X              ; B3F3
    AND #$40                    ; B3F6
    BEQ B063_B426               ; B3F8
    LDA ObjHitBy,X              ; B3FA
    AND #$3F                    ; B3FD
    TAY                         ; B3FF
    LDA ObjHitClass,Y           ; B400
    AND #$0F                    ; B403
    CMP #$02                    ; B405
    BNE B063_B426               ; B407
    LDA #$14                    ; B409
    STA SndRequest              ; B40B
    LDY PadObjSlot              ; B40E
    LDA #$05                    ; B411
    STA ObjAction,Y             ; B413
    LDA ObjConvert,Y            ; B416
    AND #$8F                    ; B419
    ORA #$A0                    ; B41B
    STA ObjConvert,Y            ; B41D
    JSR ClearObject             ; B420
    JSR AddScorePoints5         ; B423
B063_B426:
    RTS                         ; B426
StartObjectFall:
; Y acceleration $0CE0 = 8, then $AE85 with $00 = 2 or 6 (random)
    LDA #$08                    ; B427
    STA ObjAccelYFrac,X         ; B429
    LDA #$00                    ; B42C
    STA ObjAccelYLo,X           ; B42E
    STA ObjAccelYHi,X           ; B431
    JSR RandomNext              ; B434
    LDA RandomSeed              ; B437
    AND #$01                    ; B439
    ASL A                       ; B43B
    ASL A                       ; B43C
    CLC                         ; B43D
    ADC #$02                    ; B43E
    STA $00                     ; B440
    JSR SetObjectSpeedFromTable ; B442
    RTS                         ; B445
CountType5Action0:
; at each animation end $0682 + 1; at 16: window state $067F = 2, action 1
    JSR CheckAnimLastTick       ; B446
    BNE B063_B474               ; B449
    LDY ObjInitByte15,X         ; B44B
    LDA WindowRecords+3,Y       ; B44E
    CLC                         ; B451
    ADC #$01                    ; B452
    STA WindowRecords+3,Y       ; B454
    CMP #$10                    ; B457
    BCC B063_B474               ; B459
    LDA #$00                    ; B45B
    STA WindowRecords+3,Y       ; B45D
    LDA #$02                    ; B460
    STA WindowRecords,Y         ; B462
    LDA #$01                    ; B465
    STA ObjAction,X             ; B467
    LDA ObjConvert,X            ; B46A
    AND #$8F                    ; B46D
    ORA #$80                    ; B46F
    STA ObjConvert,X            ; B471
B063_B474:
    RTS                         ; B474
CountType5Action1:
; the same; at 16: window state 3, action 2
    JSR CheckAnimLastTick       ; B475
    BNE B063_B4A3               ; B478
    LDY ObjInitByte15,X         ; B47A
    LDA WindowRecords+3,Y       ; B47D
    CLC                         ; B480
    ADC #$01                    ; B481
    STA WindowRecords+3,Y       ; B483
    CMP #$10                    ; B486
    BCC B063_B4A3               ; B488
    LDA #$00                    ; B48A
    STA WindowRecords+3,Y       ; B48C
    LDA #$03                    ; B48F
    STA WindowRecords,Y         ; B491
    LDA #$02                    ; B494
    STA ObjAction,X             ; B496
    LDA ObjConvert,X            ; B499
    AND #$8F                    ; B49C
    ORA #$80                    ; B49E
    STA ObjConvert,X            ; B4A0
B063_B4A3:
    RTS                         ; B4A3
CountType5Action2:
; the same; at 16: SpawnType05InColumn
    JSR CheckAnimLastTick       ; B4A4
    BNE B063_B4C5               ; B4A7
    LDY ObjInitByte15,X         ; B4A9
    LDA WindowRecords+3,Y       ; B4AC
    CLC                         ; B4AF
    ADC #$01                    ; B4B0
    STA WindowRecords+3,Y       ; B4B2
    CMP #$10                    ; B4B5
    BCC B063_B4C5               ; B4B7
    LDA #$00                    ; B4B9
    STA WindowRecords+3,Y       ; B4BB
    TXA                         ; B4BE
    PHA                         ; B4BF
    JSR SpawnType05InColumn     ; B4C0
    PLA                         ; B4C3
    TAX                         ; B4C4
B063_B4C5:
    RTS                         ; B4C5
SpawnType05InColumn:
; a free window ($067F = 0, below $0572) in the same column ($0680) and not lower: type 5, hit class 9, window state 1, slots 8-23
    LDA ObjInitByte15,X         ; B4C6
    TAX                         ; B4C9
    LDY #$00                    ; B4CA
    LDA #$00                    ; B4CC
    STA $00                     ; B4CE
    LDA #$FF                    ; B4D0
    STA $01                     ; B4D2
B063_B4D4:
    CPY WindowCount             ; B4D4
    BCS B063_B501               ; B4D7
    LDA WindowRecords,Y         ; B4D9
    BNE B063_B4F9               ; B4DC
    LDA WindowRecords+1,X       ; B4DE
    CMP WindowRecords+1,Y       ; B4E1
    BNE B063_B4F9               ; B4E4
    LDA WindowRecords+2,X       ; B4E6
    CMP WindowRecords+2,Y       ; B4E9
    BCC B063_B4F9               ; B4EC
    LDA WindowRecords+2,Y       ; B4EE
    CMP $00                     ; B4F1
    BCC B063_B4F9               ; B4F3
    STA $00                     ; B4F5
    STY $01                     ; B4F7
B063_B4F9:
    TYA                         ; B4F9
    CLC                         ; B4FA
    ADC #$10                    ; B4FB
    TAY                         ; B4FD
    JMP B063_B4D4               ; B4FE
B063_B501:
    LDA $01                     ; B501
    CMP #$FF                    ; B503
    BNE B063_B508               ; B505
    RTS                         ; B507
B063_B508:
    LDY $01                     ; B508
    LDA #$00                    ; B50A
    STA SpawnAction             ; B50C
    LDA #$01                    ; B50F
    STA WindowRecords,Y         ; B511
    LDA #$00                    ; B514
    STA WindowRecords+3,Y       ; B516
    LDA #$05                    ; B519
    STA SpawnType               ; B51B
    LDA #$48                    ; B51E
    STA SpawnSpriteAttr         ; B520
    LDA #$09                    ; B523
    STA SpawnHitClass           ; B525
    STY SpawnByte15             ; B528
    LDA #$00                    ; B52B
    STA SpawnAnimSet            ; B52D
    LDA #$00                    ; B530
    STA SpawnAngle              ; B532
    LDA #$00                    ; B535
    STA SpawnFlags              ; B537
    LDA #$FF                    ; B53A
    STA SpawnHealth             ; B53C
    LDA #$00                    ; B53F
    STA SpawnDamage             ; B541
    LDA #$06                    ; B544
    STA SpawnProBank            ; B546
    LDA #$02                    ; B549
    STA SpawnFrameBank          ; B54B
    LDA #$02                    ; B54E
    STA $04                     ; B550
    LDA #$0E                    ; B552
    STA $05                     ; B554
    JSR SpawnObjectSlots8to23   ; B556
    RTS                         ; B559
AddScorePoint:
; +1 to the score digits $05BF-$05C2 (AddDecimalDigits), +1 to $05C3/$05C4, sets $0574
    LDA ScoreDigits             ; B55A
    STA $00                     ; B55D
    LDA ScoreDigits+1           ; B55F
    STA $01                     ; B562
    LDA ScoreDigits+2           ; B564
    STA $04                     ; B567
    LDA ScoreDigits+3           ; B569
    STA $05                     ; B56C
    LDA #$01                    ; B56E
    STA $06                     ; B570
    LDA #$00                    ; B572
    STA $07                     ; B574
    STA $02                     ; B576
    STA $03                     ; B578
    JSR AddDecimalDigits        ; B57A
    LDA $00                     ; B57D
    STA ScoreDigits             ; B57F
    LDA $01                     ; B582
    STA ScoreDigits+1           ; B584
    LDA $04                     ; B587
    STA ScoreDigits+2           ; B589
    LDA $05                     ; B58C
    STA ScoreDigits+3           ; B58E
    LDA PointsCount             ; B591
    CLC                         ; B594
    ADC #$01                    ; B595
    STA PointsCount             ; B597
    LDA PointsCount+1           ; B59A
    ADC #$00                    ; B59D
    STA PointsCount+1           ; B59F
    LDA #$FF                    ; B5A2
    STA ScoreChanged            ; B5A4
    RTS                         ; B5A7
AddScorePoints2:
; AddScorePoint twice
    JSR AddScorePoint           ; B5A8
    JSR AddScorePoint           ; B5AB
    RTS                         ; B5AE
AddScorePoints5:
; AddScorePoint five times
    JSR AddScorePoint           ; B5AF
    JSR AddScorePoint           ; B5B2
    JSR AddScorePoint           ; B5B5
    JSR AddScorePoint           ; B5B8
    JSR AddScorePoint           ; B5BB
    RTS                         ; B5BE
AddScorePoints8:
; AddScorePoints5, then AddScorePoint three times
    JSR AddScorePoints5         ; B5BF
    JSR AddScorePoint           ; B5C2
    JSR AddScorePoint           ; B5C5
    JSR AddScorePoint           ; B5C8
    RTS                         ; B5CB
AddScorePoints10:
; AddScorePoints5 twice; called by the type $0D hit code at $B3BC
    JSR AddScorePoints5         ; B5CC
    JSR AddScorePoints5         ; B5CF
    RTS                         ; B5D2
SpawnType0F:
; type $0F, hit class 0, at X $FF, Y $10, slots 1-7 (called by the type $0D hit code at $B3BC)
    LDA #$0F                    ; B5D3
    STA SpawnType               ; B5D5
    LDA #$00                    ; B5D8
    STA SpawnHitClass           ; B5DA
    LDA #$10                    ; B5DD
    STA SpawnY                  ; B5DF
    LDA #$FF                    ; B5E2
    STA SpawnX                  ; B5E4
    LDA #$00                    ; B5E7
    STA SpawnYHi                ; B5E9
    STA SpawnXHi                ; B5EC
    LDA #$00                    ; B5EF
    STA SpawnAction             ; B5F1
    LDA #$28                    ; B5F4
    STA SpawnSpriteAttr         ; B5F6
    LDA #$00                    ; B5F9
    STA SpawnByte15             ; B5FB
    LDA #$00                    ; B5FE
    STA SpawnAnimSet            ; B600
    LDA #$00                    ; B603
    STA SpawnAngle              ; B605
    LDA #$00                    ; B608
    STA SpawnFlags              ; B60A
    LDA #$FF                    ; B60D
    STA SpawnHealth             ; B60F
    LDA #$00                    ; B612
    STA SpawnDamage             ; B614
    LDA #$06                    ; B617
    STA SpawnProBank            ; B619
    LDA #$02                    ; B61C
    STA SpawnFrameBank          ; B61E
    LDA #$02                    ; B621
    STA $04                     ; B623
    LDA #$0E                    ; B625
    STA $05                     ; B627
    JSR SpawnObjectSlots1to7    ; B629
    RTS                         ; B62C
SpawnType10:
; type $10, hit class $0B, record at $0E02, slots 1-7 (called by the type $0D hit code at $B3BC)
    LDA #$10                    ; B62D
    STA SpawnType               ; B62F
    LDA #$0B                    ; B632
    STA SpawnHitClass           ; B634
    LDA #$00                    ; B637
    STA SpawnAction             ; B639
    LDA #$28                    ; B63C
    STA SpawnSpriteAttr         ; B63E
    LDA #$00                    ; B641
    STA SpawnByte15             ; B643
    LDA #$00                    ; B646
    STA SpawnAnimSet            ; B648
    LDA #$00                    ; B64B
    STA SpawnAngle              ; B64D
    LDA #$00                    ; B650
    STA SpawnFlags              ; B652
    LDA #$FF                    ; B655
    STA SpawnHealth             ; B657
    LDA #$00                    ; B65A
    STA SpawnDamage             ; B65C
    LDA #$06                    ; B65F
    STA SpawnProBank            ; B661
    LDA #$02                    ; B664
    STA SpawnFrameBank          ; B666
    LDA #$02                    ; B669
    STA $04                     ; B66B
    LDA #$0E                    ; B66D
    STA $05                     ; B66F
    JSR SpawnObjectSlots1to7    ; B671
    RTS                         ; B674
SpawnType11Action0:
; type $11, action 0, hit class 0, at X $FF, Y $10, record at $0E02, slots 1-7 (called by CheckType0CHit)
    LDA #$00                    ; B675
    STA SpawnAction             ; B677
    LDA #$10                    ; B67A
    STA SpawnY                  ; B67C
    LDA #$FF                    ; B67F
    STA SpawnX                  ; B681
    LDA #$00                    ; B684
    STA SpawnYHi                ; B686
    STA SpawnXHi                ; B689
    LDA #$11                    ; B68C
    STA SpawnType               ; B68E
    LDA #$00                    ; B691
    STA SpawnHitClass           ; B693
    LDA #$48                    ; B696
    STA SpawnSpriteAttr         ; B698
    LDA #$00                    ; B69B
    STA SpawnByte15             ; B69D
    LDA #$00                    ; B6A0
    STA SpawnAnimSet            ; B6A2
    LDA #$00                    ; B6A5
    STA SpawnAngle              ; B6A7
    LDA #$00                    ; B6AA
    STA SpawnFlags              ; B6AC
    LDA #$FF                    ; B6AF
    STA SpawnHealth             ; B6B1
    LDA #$00                    ; B6B4
    STA SpawnDamage             ; B6B6
    LDA #$06                    ; B6B9
    STA SpawnProBank            ; B6BB
    LDA #$02                    ; B6BE
    STA SpawnFrameBank          ; B6C0
    LDA #$02                    ; B6C3
    STA $04                     ; B6C5
    LDA #$0E                    ; B6C7
    STA $05                     ; B6C9
    JSR SpawnObjectSlots1to7    ; B6CB
    RTS                         ; B6CE
SpawnType14Action0:
; record $0E02: type $14, action 0 (single frame $79), Y $60, X $80, then SpawnType14; called by the type $13 action 0 handler ($AA44) once it has moved left past X $80
    LDA #$00                    ; B6CF
    STA SpawnAction             ; B6D1
    LDA #$60                    ; B6D4
    STA SpawnY                  ; B6D6
    LDA #$80                    ; B6D9
    STA SpawnX                  ; B6DB
SpawnType14:
; type $14 with the action and Y/X ($0E03/$0E06/$0E08) set by the caller, hit class 0, SpawnObjectSlots1to7
    LDA #$00                    ; B6DE
    STA SpawnYHi                ; B6E0
    STA SpawnXHi                ; B6E3
    LDA #$14                    ; B6E6
    STA SpawnType               ; B6E8
    LDA #$00                    ; B6EB
    STA SpawnHitClass           ; B6ED
    LDA #$28                    ; B6F0
    STA SpawnSpriteAttr         ; B6F2
    LDA #$00                    ; B6F5
    STA SpawnByte15             ; B6F7
    LDA #$00                    ; B6FA
    STA SpawnAnimSet            ; B6FC
    LDA #$00                    ; B6FF
    STA SpawnAngle              ; B701
    LDA #$00                    ; B704
    STA SpawnFlags              ; B706
    LDA #$FF                    ; B709
    STA SpawnHealth             ; B70B
    LDA #$00                    ; B70E
    STA SpawnDamage             ; B710
    LDA #$06                    ; B713
    STA SpawnProBank            ; B715
    LDA #$02                    ; B718
    STA SpawnFrameBank          ; B71A
    LDA #$02                    ; B71D
    STA $04                     ; B71F
    LDA #$0E                    ; B721
    STA $05                     ; B723
    JSR SpawnObjectSlots1to7    ; B725
    RTS                         ; B728
SpawnType14Action1:
; type $14 action 1 at Y $70, X $70: its handler ($AACE) holds the frame index $0968 at $0578, the ones digit (frame list $7A-$83)
    LDA #$01                    ; B729
    STA SpawnAction             ; B72B
    LDA #$70                    ; B72E
    STA SpawnY                  ; B730
    LDA #$70                    ; B733
    STA SpawnX                  ; B735
    JSR SpawnType14             ; B738
    RTS                         ; B73B
SpawnType14Action2:
; type $14 action 2 at Y $70, X $68: frame index from $0579, the tens digit ($AAEF)
    LDA #$02                    ; B73C
    STA SpawnAction             ; B73E
    LDA #$70                    ; B741
    STA SpawnY                  ; B743
    LDA #$68                    ; B746
    STA SpawnX                  ; B748
    JSR SpawnType14             ; B74B
    RTS                         ; B74E
CheckType15Arrived:
; type $15 handler (all five actions): once X < $88: sound $16, ClearObject, IncrementArrivalCount, AddScorePoints10, $057C - 1; at 0 the type $13 object $05B3 to action 2 (drives off, then AdvanceStageAlt)
    LDA ObjXLo,X                ; B74F
    CMP #$88                    ; B752
    BCS B063_B77E               ; B754
    LDA #$16                    ; B756
    STA SndRequest              ; B758
    JSR ClearObject             ; B75B
    JSR IncrementArrivalCount   ; B75E
    JSR AddScorePoints10        ; B761
    DEC Type15Pending           ; B764
    LDA Type15Pending           ; B767
    BNE B063_B77E               ; B76A
    LDY TruckSlot               ; B76C
    LDA #$02                    ; B76F
    STA ObjAction,Y             ; B771
    LDA ObjConvert,Y            ; B774
    AND #$8F                    ; B777
    ORA #$80                    ; B779
    STA ObjConvert,Y            ; B77B
B063_B77E:
    RTS                         ; B77E
IncrementArrivalCount:
; two decimal digits $0578 (ones) / $0579 (tens) + 1, held at 99; shown by type $14 actions 1/2, cleared by State4A
    INC ArrivalOnes             ; B77F
    LDA ArrivalOnes             ; B782
    CMP #$0A                    ; B785
    BCC B063_B7A0               ; B787
    LDA #$00                    ; B789
    STA ArrivalOnes             ; B78B
    INC ArrivalTens             ; B78E
    LDA ArrivalTens             ; B791
    CMP #$0A                    ; B794
    BCC B063_B7A0               ; B796
    LDA #$09                    ; B798
    STA ArrivalOnes             ; B79A
    STA ArrivalTens             ; B79D
B063_B7A0:
    RTS                         ; B7A0
SpawnType15:
; type $15, action 0, Y $C8, X $FF, SpawnObjectSlots8to23; called every 32 frames by the type $13 action 1 handler while $057B (SumState4UpWindowCounts) is left, moving one from $057B to $057C
    LDA #$00                    ; B7A1
    STA SpawnAction             ; B7A3
    LDA #$C8                    ; B7A6
    STA SpawnY                  ; B7A8
    LDA #$FF                    ; B7AB
    STA SpawnX                  ; B7AD
    LDA #$00                    ; B7B0
    STA SpawnYHi                ; B7B2
    STA SpawnXHi                ; B7B5
    LDA #$15                    ; B7B8
    STA SpawnType               ; B7BA
    LDA #$00                    ; B7BD
    STA SpawnHitClass           ; B7BF
    LDA #$28                    ; B7C2
    STA SpawnSpriteAttr         ; B7C4
    LDA #$00                    ; B7C7
    STA SpawnByte15             ; B7C9
    LDA #$00                    ; B7CC
    STA SpawnAnimSet            ; B7CE
    LDA #$00                    ; B7D1
    STA SpawnAngle              ; B7D3
    LDA #$00                    ; B7D6
    STA SpawnFlags              ; B7D8
    LDA #$FF                    ; B7DB
    STA SpawnHealth             ; B7DD
    LDA #$00                    ; B7E0
    STA SpawnDamage             ; B7E2
    LDA #$06                    ; B7E5
    STA SpawnProBank            ; B7E7
    LDA #$02                    ; B7EA
    STA SpawnFrameBank          ; B7EC
    LDA #$02                    ; B7EF
    STA $04                     ; B7F1
    LDA #$0E                    ; B7F3
    STA $05                     ; B7F5
    JSR SpawnObjectSlots8to23   ; B7F7
    RTS                         ; B7FA
RestartType7FromSide:
; when property $08C0 is set (type 7 handlers at $A442/$A453): clears it, Y = random $30-$6F, X $FF with action 4 or (random) X 0 with action 5, conversion requested
    LDA ObjXHi,X                ; B7FB
    BEQ B063_B83D               ; B7FE
    LDA #$00                    ; B800
    STA ObjXHi,X                ; B802
    LDA #$FF                    ; B805
    STA ObjXLo,X                ; B807
    LDA RandomSeed              ; B80A
    AND #$3F                    ; B80C
    CLC                         ; B80E
    ADC #$30                    ; B80F
    STA ObjYLo,X                ; B811
    LDA #$04                    ; B814
    STA ObjAction,X             ; B816
    LDA ObjConvert,X            ; B819
    AND #$8F                    ; B81C
    ORA #$80                    ; B81E
    STA ObjConvert,X            ; B820
    LDA RandomSeed              ; B823
    AND #$01                    ; B825
    BEQ B063_B83D               ; B827
    LDA #$00                    ; B829
    STA ObjXLo,X                ; B82B
    LDA #$05                    ; B82E
    STA ObjAction,X             ; B830
    LDA ObjConvert,X            ; B833
    AND #$8F                    ; B836
    ORA #$80                    ; B838
    STA ObjConvert,X            ; B83A
B063_B83D:
    RTS                         ; B83D
CheckBouncerFell:
; Y >= $D8: $0580 = $FF, action 2, LoseLife
    LDA ObjYLo,X                ; B83E
    CMP #$D8                    ; B841
    BCC B063_B85C               ; B843
    LDA #$FF                    ; B845
    STA BouncerLost             ; B847
    LDA #$02                    ; B84A
    STA ObjAction,X             ; B84C
    LDA ObjConvert,X            ; B84F
    AND #$8F                    ; B852
    ORA #$80                    ; B854
    STA ObjConvert,X            ; B856
    JSR LoseLife                ; B859
B063_B85C:
    RTS                         ; B85C
SwayObjectEvery64Frames:
; every 64 frames ($057E): Y speed -$31, X speed +5 or -5 alternately ($057F)
    INC SwayTimer               ; B85D
    LDA SwayTimer               ; B860
    CMP #$40                    ; B863
    BCC B063_B8AA               ; B865
    LDA #$00                    ; B867
    STA SwayTimer               ; B869
    LDA #$00                    ; B86C
    STA ObjSpeedXLo,X           ; B86E
    STA ObjSpeedXHi,X           ; B871
    LDA #$FB                    ; B874
    STA ObjSpeedXFrac,X         ; B876
    LDA #$FF                    ; B879
    STA ObjSpeedYLo,X           ; B87B
    STA ObjSpeedYHi,X           ; B87E
    LDA #$CF                    ; B881
    STA ObjSpeedYFrac,X         ; B883
    LDA SwayDirection           ; B886
    EOR #$FF                    ; B889
    STA SwayDirection           ; B88B
    BEQ B063_B8AA               ; B88E
    LDA #$FF                    ; B890
    STA ObjSpeedXLo,X           ; B892
    STA ObjSpeedXHi,X           ; B895
    LDA #$05                    ; B898
    STA ObjSpeedXFrac,X         ; B89A
    LDA #$FF                    ; B89D
    STA ObjSpeedYLo,X           ; B89F
    STA ObjSpeedYHi,X           ; B8A2
    LDA #$CF                    ; B8A5
    STA ObjSpeedYFrac,X         ; B8A7
B063_B8AA:
    RTS                         ; B8AA
RestartStageWhenAboveA0:
; Y < $A0: state $44 and EndStageIfNoState4UpWindows
    LDA ObjYLo,X                ; B8AB
    CMP #$A0                    ; B8AE
    BCS B063_B8BA               ; B8B0
    LDA #$44                    ; B8B2
    JSR SetStateMajor           ; B8B4
    JSR EndStageIfNoState4UpWindows; B8B7
B063_B8BA:
    RTS                         ; B8BA
ClearObjectIf0580:
; ClearObject while $0580 is set
    LDA BouncerLost             ; B8BB
    BEQ B063_B8C3               ; B8BE
    JSR ClearObject             ; B8C0
B063_B8C3:
    RTS                         ; B8C3
BounceObjectAtSides:
; ReverseObjectX when X < $10 or X >= $F0
    LDA ObjXLo,X                ; B8C4
    CMP #$10                    ; B8C7
    BCC B063_B8D0               ; B8C9
    CMP #$F0                    ; B8CB
    BCS B063_B8D0               ; B8CD
    RTS                         ; B8CF
B063_B8D0:
    JSR ReverseObjectX          ; B8D0
    RTS                         ; B8D3
LaunchBouncer:
; speed index 0-7 from the type 4 object's X offset to object X in 3 px steps, SetObjectSpeedFromTableX2 on it
    LDY BouncerSlot             ; B8D4
    LDA ObjXLo,Y                ; B8D7
    SEC                         ; B8DA
    SBC ObjXLo,X                ; B8DB
    STA $00                     ; B8DE
    LDA #$0C                    ; B8E0
    SEC                         ; B8E2
    SBC $00                     ; B8E3
    LDY #$00                    ; B8E5
    CMP #$03                    ; B8E7
    BCC B063_B90A               ; B8E9
    INY                         ; B8EB
    CMP #$06                    ; B8EC
    BCC B063_B90A               ; B8EE
    INY                         ; B8F0
    CMP #$09                    ; B8F1
    BCC B063_B90A               ; B8F3
    INY                         ; B8F5
    CMP #$0C                    ; B8F6
    BCC B063_B90A               ; B8F8
    INY                         ; B8FA
    CMP #$0F                    ; B8FB
    BCC B063_B90A               ; B8FD
    INY                         ; B8FF
    CMP #$12                    ; B900
    BCC B063_B90A               ; B902
    INY                         ; B904
    CMP #$15                    ; B905
    BCC B063_B90A               ; B907
    INY                         ; B909
B063_B90A:
    STY $00                     ; B90A
    TXA                         ; B90C
    PHA                         ; B90D
    LDX BouncerSlot             ; B90E
    JSR SetObjectSpeedFromTableX2; B911
    PLA                         ; B914
    TAX                         ; B915
    RTS                         ; B916
LaunchBouncerWide:
; the same in 4 px steps (type 3 actions 4 and up)
    LDY BouncerSlot             ; B917
    LDA ObjXLo,Y                ; B91A
    SEC                         ; B91D
    SBC ObjXLo,X                ; B91E
    STA $00                     ; B921
    LDA #$10                    ; B923
    SEC                         ; B925
    SBC $00                     ; B926
    LDY #$00                    ; B928
    CMP #$04                    ; B92A
    BCC B063_B94D               ; B92C
    INY                         ; B92E
    CMP #$08                    ; B92F
    BCC B063_B94D               ; B931
    INY                         ; B933
    CMP #$0C                    ; B934
    BCC B063_B94D               ; B936
    INY                         ; B938
    CMP #$10                    ; B939
    BCC B063_B94D               ; B93B
    INY                         ; B93D
    CMP #$14                    ; B93E
    BCC B063_B94D               ; B940
    INY                         ; B942
    CMP #$18                    ; B943
    BCC B063_B94D               ; B945
    INY                         ; B947
    CMP #$1C                    ; B948
    BCC B063_B94D               ; B94A
    INY                         ; B94C
B063_B94D:
    STY $00                     ; B94D
    TXA                         ; B94F
    PHA                         ; B950
    LDX BouncerSlot             ; B951
    JSR SetObjectSpeedFromTableX2; B954
    PLA                         ; B957
    TAX                         ; B958
    RTS                         ; B959
CheckType3Hit:
; type 3 hit by class 1 (while $0580 is clear): sound $12, $0672 = 0, DropCarriedObject, LaunchBouncer or LaunchBouncerWide; hit by class 1, 4, 5, 6, 8, $0C or $0D: action 2 or 5
    LDA BouncerLost             ; B95A
    BNE B063_B98D               ; B95D
    LDA ObjHitBy,X              ; B95F
    AND #$40                    ; B962
    BEQ B063_B98D               ; B964
    LDA ObjHitBy,X              ; B966
    AND #$3F                    ; B969
    TAY                         ; B96B
    LDA ObjHitClass,Y           ; B96C
    AND #$0F                    ; B96F
    CMP #$01                    ; B971
    BEQ B063_B98E               ; B973
    CMP #$04                    ; B975
    BEQ B063_B9B0               ; B977
    CMP #$05                    ; B979
    BEQ B063_B9B0               ; B97B
    CMP #$06                    ; B97D
    BEQ B063_B9B0               ; B97F
    CMP #$08                    ; B981
    BEQ B063_B9B0               ; B983
    CMP #$0C                    ; B985
    BEQ B063_B9B0               ; B987
    CMP #$0D                    ; B989
    BEQ B063_B9B0               ; B98B
B063_B98D:
    RTS                         ; B98D
B063_B98E:
    LDA BouncerLost             ; B98E
    BNE B063_B9C9               ; B991
    LDA #$12                    ; B993
    STA SndRequest              ; B995
    LDA #$00                    ; B998
    STA BouncerHitWindow        ; B99A
    JSR DropCarriedObject       ; B99D
    LDA ObjAction,X             ; B9A0
    CMP #$04                    ; B9A3
    BCS B063_B9AD               ; B9A5
    JSR LaunchBouncer           ; B9A7
    JMP B063_B9B0               ; B9AA
B063_B9AD:
    JSR LaunchBouncerWide       ; B9AD
B063_B9B0:
    LDY #$02                    ; B9B0
    LDA ObjAction,X             ; B9B2
    CMP #$04                    ; B9B5
    BCC B063_B9BB               ; B9B7
    LDY #$05                    ; B9B9
B063_B9BB:
    TYA                         ; B9BB
    STA ObjAction,X             ; B9BC
    LDA ObjConvert,X            ; B9BF
    AND #$8F                    ; B9C2
    ORA #$A0                    ; B9C4
    STA ObjConvert,X            ; B9C6
B063_B9C9:
    RTS                         ; B9C9
LoseLife:
; sets $0575, lives $05C5 - 1, state $4E when none are left
    LDA #$FF                    ; B9CA
    STA LivesChanged            ; B9CC
    DEC Lives                   ; B9CF
    LDA Lives                   ; B9D2
    BNE B063_B9DC               ; B9D5
    LDA #$4E                    ; B9D7
    JSR SetStateMajor           ; B9D9
B063_B9DC:
    RTS                         ; B9DC
EndStageIfNoState1to3Windows:
; returns 0 while a window has state 1-3; at the $FF end mark SumState4UpWindowCounts, state $4A, returns $FF
    LDY #$00                    ; B9DD
B063_B9DF:
    LDA WindowRecords,Y         ; B9DF
    BEQ B063_B9EC               ; B9E2
    CMP #$FF                    ; B9E4
    BEQ B063_B9F4               ; B9E6
    CMP #$04                    ; B9E8
    BCC B063_B9FF               ; B9EA
B063_B9EC:
    TYA                         ; B9EC
    CLC                         ; B9ED
    ADC #$10                    ; B9EE
    TAY                         ; B9F0
    JMP B063_B9DF               ; B9F1
B063_B9F4:
    JSR SumState4UpWindowCounts ; B9F4
    LDA #$4A                    ; B9F7
    JSR SetStateMajor           ; B9F9
    LDA #$FF                    ; B9FC
    RTS                         ; B9FE
B063_B9FF:
    LDA #$00                    ; B9FF
    RTS                         ; BA01
SumState4UpWindowCounts:
; $057B = the sum of $0682 over the windows with state 4 or more
    LDY #$00                    ; BA02
    STY $00                     ; BA04
B063_BA06:
    LDA WindowRecords,Y         ; BA06
    BEQ B063_BA1B               ; BA09
    CMP #$FF                    ; BA0B
    BEQ B063_BA23               ; BA0D
    CMP #$04                    ; BA0F
    BCC B063_BA1B               ; BA11
    LDA WindowRecords+3,Y       ; BA13
    CLC                         ; BA16
    ADC $00                     ; BA17
    STA $00                     ; BA19
B063_BA1B:
    TYA                         ; BA1B
    CLC                         ; BA1C
    ADC #$10                    ; BA1D
    TAY                         ; BA1F
    JMP B063_BA06               ; BA20
B063_BA23:
    LDA $00                     ; BA23
    STA WindowCountLeft         ; BA25
    RTS                         ; BA28
EndStageIfNoState4UpWindows:
; returns 0 while a window has state 4 or more; otherwise state $4A, $057B = 0, returns $FF
    LDY #$00                    ; BA29
B063_BA2B:
    LDA WindowRecords,Y         ; BA2B
    BEQ B063_BA38               ; BA2E
    CMP #$FF                    ; BA30
    BEQ B063_BA40               ; BA32
    CMP #$04                    ; BA34
    BCS B063_BA4D               ; BA36
B063_BA38:
    TYA                         ; BA38
    CLC                         ; BA39
    ADC #$10                    ; BA3A
    TAY                         ; BA3C
    JMP B063_BA2B               ; BA3D
B063_BA40:
    LDA #$4A                    ; BA40
    JSR SetStateMajor           ; BA42
    LDA #$00                    ; BA45
    STA WindowCountLeft         ; BA47
    LDA #$FF                    ; BA4A
    RTS                         ; BA4C
B063_BA4D:
    LDA #$00                    ; BA4D
    RTS                         ; BA4F
AdvanceStageAlt:
; the same code as AdvanceStage in bank $060: $05AF + 1, state $44 below 10, else $4C; called by the type $13 action 2 handler at X = 0
    INC CurrentStage            ; BA50
    LDA CurrentStage            ; BA53
    CMP #$0A                    ; BA56
    BCC B063_BA60               ; BA58
    LDA #$4C                    ; BA5A
    JSR SetStateMajor           ; BA5C
    RTS                         ; BA5F
B063_BA60:
    LDA #$44                    ; BA60
    JSR SetStateMajor           ; BA62
    RTS                         ; BA65
StartWindowToggleA:
; marks the window pending ($0686 = $FF), then QueueWindowToggleA
    LDY ObjInitByte15,X         ; BA66
    LDA #$FF                    ; BA69
    STA WindowRecords+7,Y       ; BA6B
QueueWindowToggleA:
; at most 3 per frame ($0584): window frame $0683 toggled, 2 x 2 block from screen offset $0840 + 4 * frame at the window ($0684/$0685); clears $0686
    LDA WindowTogglesThisFrame  ; BA6E
    CMP #$03                    ; BA71
    BCS B063_BAA8               ; BA73
    INC WindowTogglesThisFrame  ; BA75
    LDY ObjInitByte15,X         ; BA78
    LDA WindowRecords+4,Y       ; BA7B
    EOR #$01                    ; BA7E
    STA WindowRecords+4,Y       ; BA80
    ASL A                       ; BA83
    ASL A                       ; BA84
    CLC                         ; BA85
    ADC #$40                    ; BA86
    STA $04                     ; BA88
    LDA #$00                    ; BA8A
    ADC #$08                    ; BA8C
    STA $05                     ; BA8E
QueueWindowBlock:
; shared tail of QueueWindowToggleA/B/C: $0686,Y = 0, then QueueScreenBlockX2 of a 2x2 block from ($04) to the window address $0684/$0685,Y
    LDA #$00                    ; BA90
    STA WindowRecords+7,Y       ; BA92
    LDA WindowRecords+5,Y       ; BA95
    STA $02                     ; BA98
    LDA WindowRecords+6,Y       ; BA9A
    STA $03                     ; BA9D
    LDA #$02                    ; BA9F
    STA $06                     ; BAA1
    STA $07                     ; BAA3
    JSR QueueScreenBlockX2      ; BAA5
B063_BAA8:
    RTS                         ; BAA8
StartWindowToggleB:
; the same with screen offset $0848
    LDY ObjInitByte15,X         ; BAA9
    LDA #$FF                    ; BAAC
    STA WindowRecords+7,Y       ; BAAE
QueueWindowToggleB:
; the same with screen offset $0848
    LDA WindowTogglesThisFrame  ; BAB1
    CMP #$03                    ; BAB4
    BCS B063_BAA8               ; BAB6
    INC WindowTogglesThisFrame  ; BAB8
    LDY ObjInitByte15,X         ; BABB
    LDA WindowRecords+4,Y       ; BABE
    EOR #$01                    ; BAC1
    STA WindowRecords+4,Y       ; BAC3
    ASL A                       ; BAC6
    ASL A                       ; BAC7
    CLC                         ; BAC8
    ADC #$48                    ; BAC9
    STA $04                     ; BACB
    LDA #$00                    ; BACD
    ADC #$08                    ; BACF
    STA $05                     ; BAD1
    JMP QueueWindowBlock        ; BAD3
StartWindowToggleC:
; the same with screen offset $0850
    LDY ObjInitByte15,X         ; BAD6
    LDA #$FF                    ; BAD9
    STA WindowRecords+7,Y       ; BADB
QueueWindowToggleC:
; the same with screen offset $0850
    LDA WindowTogglesThisFrame  ; BADE
    CMP #$03                    ; BAE1
    BCS B063_BB03               ; BAE3
    INC WindowTogglesThisFrame  ; BAE5
    LDY ObjInitByte15,X         ; BAE8
    LDA WindowRecords+4,Y       ; BAEB
    EOR #$01                    ; BAEE
    STA WindowRecords+4,Y       ; BAF0
    ASL A                       ; BAF3
    ASL A                       ; BAF4
    CLC                         ; BAF5
    ADC #$50                    ; BAF6
    STA $04                     ; BAF8
    LDA #$00                    ; BAFA
    ADC #$08                    ; BAFC
    STA $05                     ; BAFE
    JMP QueueWindowBlock        ; BB00
B063_BB03:
    RTS                         ; BB03
RetryWindowToggleA:
; QueueWindowToggleA if the window is still pending ($0686 = $FF)
    LDY ObjInitByte15,X         ; BB04
    LDA WindowRecords+7,Y       ; BB07
    CMP #$FF                    ; BB0A
    BNE B063_BB11               ; BB0C
    JSR QueueWindowToggleA      ; BB0E
B063_BB11:
    RTS                         ; BB11
RetryWindowToggleB:
; QueueWindowToggleB if the window is still pending
    LDY ObjInitByte15,X         ; BB12
    LDA WindowRecords+7,Y       ; BB15
    CMP #$FF                    ; BB18
    BNE B063_BB1F               ; BB1A
    JSR QueueWindowToggleB      ; BB1C
B063_BB1F:
    RTS                         ; BB1F
RetryWindowToggleC:
; QueueWindowToggleC if the window is still pending
    LDY ObjInitByte15,X         ; BB20
    LDA WindowRecords+7,Y       ; BB23
    CMP #$FF                    ; BB26
    BNE B063_BB2D               ; BB28
    JSR QueueWindowToggleC      ; BB2A
B063_BB2D:
    RTS                         ; BB2D
RestoreWindowBlock:
; the window's own 2 x 2 screen block ($0684/$0685) queued back over it, then WaitFrameRunObjects
    LDY ObjInitByte15,X         ; BB2E
    LDA WindowRecords+5,Y       ; BB31
    STA $04                     ; BB34
    STA $02                     ; BB36
    LDA WindowRecords+6,Y       ; BB38
    STA $05                     ; BB3B
    STA $03                     ; BB3D
    LDA #$02                    ; BB3F
    STA $06                     ; BB41
    STA $07                     ; BB43
    JSR QueueScreenBlockX2      ; BB45
    JSR WaitFrameRunObjects     ; BB48
    RTS                         ; BB4B
; data region $0C7B4C-$0C7B4C (unused): bank 063 $BB4C: opcode byte ($AD) of LDA $0580, the first instruction of the never-run routine $BB4C-$BB67 (LDA $0580, BNE $BB67, LDA $0AD0,X, AND #$40, BEQ, ... CMP #$02, BEQ $BB68, RTS: a hit test like CheckType0EHit), the rest of which is noted at $BB4D; its only caller is JSR $BB4C at $AC8E in the action-0 handler $AC8B of object type 24, which is never created (see the notes at $AC78 and $A031): no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 060-07F gives $BB4C anywhere else and no branch targets it (the pair at $AC8F is that JSR operand); its only flag in the recordings is the discarded read after the RTS at $BB4B
    .byte $AD
; data region $0C7B4D-$0C7B89 (unused): never-run code inside a routine whose bytes before $BB4D are identified: (operand of LDA $0580), BNE $BB67, LDA $0AD0,X, AND #$40, BEQ $BB67, LDA $0AD0,X, AND #$3F, TAY, LDA $0AB8,Y, AND #$0F, CMP #$02, BEQ $BB68, RTS, JSR $BBE5, JSR $EABB, RTS, LDA $0583, BNE $BBD4, LDA #$FF, STA $0583, LDA #$18 ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $BB68, $BB6F (the instructions after each RTS/JMP), and no decoded code branches into it
    .byte $80,$05,$D0,$16,$BD,$D0,$0A,$29,$40,$F0,$0F,$BD,$D0,$0A,$29,$3F
    .byte $A8,$B9,$B8,$0A,$29,$0F,$C9,$02,$F0,$01,$60,$20,$E5,$BB,$20,$BB
    .byte $EA,$60,$AD,$83,$05,$D0,$60,$A9,$FF,$8D,$83,$05,$A9,$18,$8D,$02
    .byte $0E,$A9,$00,$8D,$03,$0E,$A9,$08,$8D,$10,$0E,$A9,$0E,$8D,$0A,$0E
    .byte $A9,$00,$8D,$09,$0E,$8D,$07,$0E,$BD,$A8,$08,$8D,$08,$0E,$BD,$60
    .byte $08,$8D,$06,$0E,$A9,$00,$8D,$04,$0E,$A9,$00,$8D,$05,$0E,$A9,$00
    .byte $8D,$0B,$0E,$A9,$FF,$8D,$0C,$0E,$A9,$00,$8D,$0D,$0E,$A9,$06,$8D
    .byte $0E,$0E,$A9,$02,$8D,$0F,$0E,$A9
; data region $0C7BC5-$0C7BF7 (unused): never-run code inside a routine whose bytes before $BBC5 are identified: (operand of LDA #$00), STA $0E11, LDA #$02, STA $04, LDA #$0E, STA $05, JSR $EDC2, RTS, LDA $0860,X, CMP #$E0, BCC $BBE4, LDA #$00, STA $0583, JSR $EABB, RTS, LDA #$18, STA $0E02, LDA #$01, STA $0E03, LDA #$08, STA $0E10 ... (continues into the identified bytes after it); decodes with legal opcodes on the instruction boundaries of the identified bytes before it; no JSR/JMP operand, word or immediate pair in banks 060-07F outside this run gives its entry points $BBD5, $BBE5 (the instructions after each RTS/JMP) other than JSRs in never-run code at $AC91, $BB68, and no decoded code branches into it
    .byte $00,$8D,$11,$0E,$A9,$02,$85,$04,$A9,$0E,$85,$05,$20,$C2,$ED,$60
    .byte $BD,$60,$08,$C9,$E0,$90,$08,$A9,$00,$8D,$83,$05,$20,$BB,$EA,$60
    .byte $A9,$18,$8D,$02,$0E,$A9,$01,$8D,$03,$0E,$A9,$08,$8D,$10,$0E,$A9
    .byte $00,$8D,$0A,$0E,$A9,$00,$8D,$04,$0E,$A9,$00,$8D,$05,$0E,$A9,$00
    .byte $8D,$0B,$0E,$A9,$FF,$8D,$0C,$0E,$A9,$00,$8D,$0D,$0E,$A9,$06,$8D
    .byte $0E,$0E,$A9,$02,$8D,$0F,$0E,$A9,$00,$8D,$11,$0E,$A9,$02,$85,$04
    .byte $A9,$0E,$85,$05,$20,$C2,$ED,$60
WaitFrameRunObjects:
; keeps X and Y; with NMIFlag bit 7 set runs ClrACTFun, AllEVTCVTFun, AllEVTPosiFun, AllEVTActFunBanked and DrawObjects, then WaitNMI
    TXA                         ; BC2D
    PHA                         ; BC2E
    TYA                         ; BC2F
    PHA                         ; BC30
    LDA NMIFlag                 ; BC31
    ORA #$80                    ; BC33
    STA NMIFlag                 ; BC35
    JSR ClrACTFun               ; BC37
    JSR AllEVTCVTFun            ; BC3A
    JSR AllEVTPosiFun           ; BC3D
    JSR AllEVTActFunBanked      ; BC40
    JSR DrawObjects             ; BC43
    LDA NMIFlag                 ; BC46
    AND #$7F                    ; BC48
    STA NMIFlag                 ; BC4A
    JSR WaitNMI                 ; BC4C
    LDA NMIFlag                 ; BC4F
    ORA #$80                    ; BC51
    STA NMIFlag                 ; BC53
    JSR ClrACTFun               ; BC55
    PLA                         ; BC58
    TAY                         ; BC59
    PLA                         ; BC5A
    TAX                         ; BC5B
    RTS                         ; BC5C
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
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00
