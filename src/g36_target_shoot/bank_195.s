; Target Shoot -- bank $195, file $32A000-$32BFFF, CPU $A000-$BFFF
; code 4889 bytes, CPU data 696, graphics 0, untouched 3157
.segment "BANK_195"

    .byte $0A
B195_A001:
    .addr B195_A02D             ; A001
    .addr B195_A057             ; A003
    .addr B195_A073             ; A005
    .addr B195_A08F             ; A007
    .addr B195_A0D5             ; A009
    .addr B195_A11B             ; A00B
    .addr B195_A176             ; A00D
    .addr B195_A1D1             ; A00F
    .addr B195_A2A5             ; A011
    .addr B195_A379             ; A013
    .addr B195_A394             ; A015
    .addr B195_A3AD             ; A017
    .addr B195_A3C6             ; A019
    .addr B195_A3D9             ; A01B
    .addr B195_A3FB             ; A01D
    .addr B195_A434             ; A01F
    .addr B195_A455             ; A021
    .addr B195_A4D1             ; A023
    .addr B195_A4F1             ; A025
    .addr B195_A51A             ; A027
    .addr B195_A52A             ; A029
    .addr B195_A55E             ; A02B
B195_A02D:
    .addr B195_A02F             ; A02D
B195_A02F:
    .addr B195_A031             ; A02F
B195_A031:
    .addr B195_A033             ; A031
B195_A033:
    .addr B195_A03C             ; A033
    .byte $18,$01,$00,$00,$00,$00,$02
B195_A03C:
    LDA PadPressed              ; A03C
    AND #$80                    ; A03E
    BEQ B195_A049               ; A040
    JSR ClearObject             ; A042
    JSR SpawnType1InSlot0       ; A045
    RTS                         ; A048
B195_A049:
    LDA PadPressed              ; A049
    AND #$40                    ; A04B
    BEQ B195_A056               ; A04D
    JSR ClearObject             ; A04F
    JSR SpawnType2InSlot0       ; A052
    RTS                         ; A055
B195_A056:
    RTS                         ; A056
B195_A057:
; data region $32A057-$32A057 (table): bank 195 $A057: low byte of entry 0 (word $A059, the set list) of the group list $A057 of object type 1 (type table $A001 entry 1), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A058 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A056, so its own flag proves nothing
    .addr B195_A059             ; A057
B195_A059:
    .addr B195_A05B             ; A059
B195_A05B:
    .addr B195_A05D             ; A05B
B195_A05D:
    .addr B195_A066             ; A05D
    .byte $18,$01,$00,$00,$00,$00,$1F
B195_A066:
    JSR CheckObjectAnimEnd      ; A066
    BNE B195_A072               ; A069
    JSR ClearObject             ; A06B
    JSR SpawnType0InSlot0       ; A06E
    RTS                         ; A071
B195_A072:
    RTS                         ; A072
B195_A073:
; data region $32A073-$32A073 (table): bank 195 $A073: low byte of entry 0 (word $A075, the set list) of the group list $A073 of object type 2 (type table $A001 entry 2), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A074 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A072, so its own flag proves nothing
    .addr B195_A075             ; A073
B195_A075:
    .addr B195_A077             ; A075
B195_A077:
    .addr B195_A079             ; A077
B195_A079:
    .addr B195_A082             ; A079
    .byte $18,$01,$00,$00,$00,$00,$1D
B195_A082:
    JSR CheckObjectAnimEnd      ; A082
    BNE B195_A08E               ; A085
    JSR ClearObject             ; A087
    JSR SpawnType0InSlot0       ; A08A
    RTS                         ; A08D
B195_A08E:
    RTS                         ; A08E
B195_A08F:
; data region $32A08F-$32A08F (table): bank 195 $A08F: low byte of entry 0 (word $A091, the set list) of the group list $A08F of object type 3 (type table $A001 entry 3), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A090 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A08E, so its own flag proves nothing
    .addr B195_A091             ; A08F
B195_A091:
    .addr B195_A093             ; A091
B195_A093:
    .addr B195_A099             ; A093
    .addr B195_A0B8             ; A095
; data region $32A097-$32A098 (unused): action table entry 2 (word $A0CB) of object type 3 (action table $A093): type 3 is spawned only by TrySpawnRandomObject with SpawnAction 0 and SpawnAnimSet 0, its action-0 handler $A0A2 sets ObjAction 1, and no code sets action 2 for it (the only LDA #$02 / STA ObjAction,X are in the type 7 and 8 handlers at $A226/$A2FA; InitObject takes action 0 from the spawn record)
    .addr B195_A0CB             ; A097
B195_A099:
    .addr B195_A0A2             ; A099
    .byte $10,$01,$00,$00,$00,$00
; data region $32A0A1-$32A0A1 (unused): frame list (+8, one frame $06) of type 3's action-0 record $A099: on its first run, which comes after EVTCVTFun and before AllEVTActFunBanked in the frame loop, the handler sets ObjAction 1 and ObjConvert $A0 (bit 6 clear), so EVTActFun (needs bit 6) never reads this list; the next conversion loads the action-1 record
    .byte $06
B195_A0A2:
    JSR LoadTypeMotionSet1      ; A0A2
    JSR SpawnType5AtTypePos     ; A0A5
    LDA #$01                    ; A0A8
    STA ObjAction,X             ; A0AA
    LDA ObjConvert,X            ; A0AD
    AND #$8F                    ; A0B0
    ORA #$A0                    ; A0B2
    STA ObjConvert,X            ; A0B4
    RTS                         ; A0B7
B195_A0B8:
; data region $32A0B8-$32A0B8 (table): bank 195 $A0B8: low byte of the handler word $A0C1 at +0 of action record $A0B8 (object type 3, group 0, set 0, action 1: entry 1 of action list $A093), read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A0B9 at $EEBC; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A0C1 runs), so this byte is really read; it is also the discarded read after the RTS at $A0B7, which is why its own flag proves nothing
    .addr B195_A0C1             ; A0B8
    .byte $10,$01,$00,$00,$00,$00,$06
B195_A0C1:
    JSR CheckObjectInBand64     ; A0C1
    JSR CheckObjectInBand96     ; A0C4
    JSR LoadTypeFields8to10     ; A0C7
    RTS                         ; A0CA
B195_A0CB:
; data region $32A0CB-$32A0CB (unused): bank 195 $A0CB: first byte (low byte of the handler word $A0D4) of the action-2 record $A0CB of object type 3, whose other bytes and handler (a lone RTS) are noted as unused at $A0CC: the record is named only by entry 2 (word at $A097, noted as unused) of type 3's action list $A093, so EVTCVTFun (record read at $EEB6) never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $A0CB anywhere else and no branch targets it (the word at $A097 is that list entry); its only flag in the recordings is the discarded read after the RTS at $A0CA
    .addr B195_A0D4             ; A0CB
    .byte $10,$01,$00,$00,$00,$00,$06
B195_A0D4:
    .byte $60
B195_A0D5:
    .addr B195_A0D7             ; A0D5
B195_A0D7:
    .addr B195_A0D9             ; A0D7
B195_A0D9:
    .addr B195_A0DF             ; A0D9
    .addr B195_A0FE             ; A0DB
; data region $32A0DD-$32A0DE (unused): action table entry 2 (word $A111) of object type 4 (action table $A0D9): type 4 is spawned only by TrySpawnRandomObject with action 0, its handler $A0E8 sets 1, and no code sets action 2 for it (see $A097)
    .addr B195_A111             ; A0DD
B195_A0DF:
    .addr B195_A0E8             ; A0DF
    .byte $10,$01,$00,$00,$00,$00
; data region $32A0E7-$32A0E7 (unused): frame list (+8, one frame $08) of type 4's action-0 record $A0DF: on its first run, which comes after EVTCVTFun and before AllEVTActFunBanked in the frame loop, the handler sets ObjAction 1 and ObjConvert $A0 (bit 6 clear), so EVTActFun (needs bit 6) never reads this list; the next conversion loads the action-1 record
    .byte $08
B195_A0E8:
    JSR LoadTypeMotionSet1      ; A0E8
    JSR SpawnType6AtTypePos     ; A0EB
    LDA #$01                    ; A0EE
    STA ObjAction,X             ; A0F0
    LDA ObjConvert,X            ; A0F3
    AND #$8F                    ; A0F6
    ORA #$A0                    ; A0F8
    STA ObjConvert,X            ; A0FA
    RTS                         ; A0FD
B195_A0FE:
; data region $32A0FE-$32A0FE (table): bank 195 $A0FE: low byte of the handler word $A107 at +0 of action record $A0FE (object type 4, group 0, set 0, action 1: entry 1 of action list $A0D9), read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A0FF at $EEBC; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A107 runs), so this byte is really read; it is also the discarded read after the RTS at $A0FD, which is why its own flag proves nothing
    .addr B195_A107             ; A0FE
    .byte $10
B195_A101:
    .byte $01
B195_A102:
; data region $32A102-$32A105 (unused): bytes +4..+7 (zero) of type 4's action-1 record $A0FE, which no code reads (EVTCVTFun reads +0..+3, EVTActFun the frame list from +8 at $A106); the labels $A101/$A102 are EVTCVTFun's second type table for types $80 and up (LDA $A101,Y / $A102,Y when type * 2 carries), which no object type reaches (types 0-$15)
    .byte $00,$00,$00,$00,$08
B195_A107:
    JSR CheckObjectInBand64     ; A107
    JSR CheckObjectInBand96     ; A10A
    JSR LoadTypeFields8to10     ; A10D
    RTS                         ; A110
B195_A111:
; data region $32A111-$32A111 (unused): bank 195 $A111: first byte (low byte of the handler word $A11A) of the action-2 record $A111 of object type 4, whose other bytes and handler (a lone RTS) are noted as unused at $A112: the record is named only by entry 2 (word at $A0DD, noted as unused) of type 4's action list $A0D9, so EVTCVTFun (record read at $EEB6) never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 190-197 gives $A111 anywhere else and no branch targets it (the word at $A0DD is that list entry); its only flag in the recordings is the discarded read after the RTS at $A110
    .addr B195_A11A             ; A111
    .byte $10,$01,$00,$00,$00,$00,$08
B195_A11A:
    .byte $60
B195_A11B:
    .addr B195_A11D             ; A11B
B195_A11D:
    .addr B195_A11F             ; A11D
B195_A11F:
    .addr B195_A123             ; A11F
    .addr B195_A13F             ; A121
B195_A123:
    .addr B195_A12C             ; A123
    .byte $10,$01,$00,$00,$00,$00
; data region $32A12B-$32A12B (unused): frame list (+8, one frame $07) of type 5's action-0 record $A123 (handler $A12C): on its first run, which comes after EVTCVTFun and before AllEVTActFunBanked in the frame loop, the handler sets ObjAction 1 and ObjConvert $A0 (bit 6 clear), so EVTActFun (needs bit 6) never reads this list; the next conversion loads the action-1 record
    .byte $07
B195_A12C:
    JSR LoadTypeMotionSet2      ; A12C
    LDA #$01                    ; A12F
    STA ObjAction,X             ; A131
    LDA ObjConvert,X            ; A134
    AND #$8F                    ; A137
    ORA #$A0                    ; A139
    STA ObjConvert,X            ; A13B
    RTS                         ; A13E
B195_A13F:
; data region $32A13F-$32A13F (table): bank 195 $A13F: low byte of the handler word $A148 at +0 of action record $A13F (object type 5, group 0, set 0, action 1: entry 1 of action list $A11F), read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A140 at $EEBC; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A148 runs), so this byte is really read; it is also the discarded read after the RTS at $A13E, which is why its own flag proves nothing
    .addr B195_A148             ; A13F
    .byte $10,$01,$00,$00,$00,$00,$07
B195_A148:
    LDA ObjParent,X             ; A148
    TAY                         ; A14B
    LDA EVTType,Y               ; A14C
    CMP #$03                    ; A14F
    BEQ B195_A157               ; A151
    JSR ClearObject             ; A153
    RTS                         ; A156
B195_A157:
    STX HitSourceSlot           ; A157
    LDA ObjYLo,X                ; A15A
    STA TempObjY                ; A15D
    LDA ObjYLo,Y                ; A160
    SEC                         ; A163
    SBC TempObjY                ; A164
    CMP #$06                    ; A167
    BCS B195_A175               ; A169
    TYA                         ; A16B
    TAX                         ; A16C
    JSR ClearObject             ; A16D
    LDA HitSourceSlot           ; A170
    TAX                         ; A173
    RTS                         ; A174
B195_A175:
    RTS                         ; A175
B195_A176:
; data region $32A176-$32A176 (table): bank 195 $A176: low byte of entry 0 (word $A178, the set list) of the group list $A176 of object type 6 (type table $A001 entry 6), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A177 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A175, so its own flag proves nothing
    .addr B195_A178             ; A176
B195_A178:
    .addr B195_A17A             ; A178
B195_A17A:
    .addr B195_A17E             ; A17A
    .addr B195_A19A             ; A17C
B195_A17E:
    .addr B195_A187             ; A17E
    .byte $10,$01,$00,$00,$00,$00
; data region $32A186-$32A186 (unused): frame list (+8, one frame $07) of type 6's action-0 record $A17E (handler $A187): on its first run, which comes after EVTCVTFun and before AllEVTActFunBanked in the frame loop, the handler sets ObjAction 1 and ObjConvert $A0 (bit 6 clear), so EVTActFun (needs bit 6) never reads this list; the next conversion loads the action-1 record
    .byte $07
B195_A187:
    JSR LoadTypeMotionSet2      ; A187
    LDA #$01                    ; A18A
    STA ObjAction,X             ; A18C
    LDA ObjConvert,X            ; A18F
    AND #$8F                    ; A192
    ORA #$A0                    ; A194
    STA ObjConvert,X            ; A196
    RTS                         ; A199
B195_A19A:
; data region $32A19A-$32A19A (table): bank 195 $A19A: low byte of the handler word $A1A3 at +0 of action record $A19A (object type 6, group 0, set 0, action 1: entry 1 of action list $A17A), read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A19B at $EEBC; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A1A3 runs), so this byte is really read; it is also the discarded read after the RTS at $A199, which is why its own flag proves nothing
    .addr B195_A1A3             ; A19A
    .byte $10,$01,$00,$00,$00,$00,$07
B195_A1A3:
    LDA ObjParent,X             ; A1A3
    TAY                         ; A1A6
    LDA EVTType,Y               ; A1A7
    CMP #$04                    ; A1AA
    BEQ B195_A1B2               ; A1AC
    JSR ClearObject             ; A1AE
    RTS                         ; A1B1
B195_A1B2:
    STX HitSourceSlot           ; A1B2
    LDA ObjYLo,X                ; A1B5
    STA TempObjY                ; A1B8
    LDA ObjYLo,Y                ; A1BB
    SEC                         ; A1BE
    SBC TempObjY                ; A1BF
    CMP #$06                    ; A1C2
    BCS B195_A1D0               ; A1C4
    TYA                         ; A1C6
    TAX                         ; A1C7
    JSR ClearObject             ; A1C8
    LDA HitSourceSlot           ; A1CB
    TAX                         ; A1CE
    RTS                         ; A1CF
B195_A1D0:
    RTS                         ; A1D0
B195_A1D1:
; data region $32A1D1-$32A1D1 (table): bank 195 $A1D1: low byte of entry 0 (word $A1D3, the set list) of the group list $A1D1 of object type 7 (type table $A001 entry 7), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A1D2 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A1D0, so its own flag proves nothing
    .addr B195_A1D3             ; A1D1
B195_A1D3:
    .addr B195_A1D5             ; A1D3
B195_A1D5:
    .addr B195_A28C             ; A1D5
    .addr B195_A1DB             ; A1D7
    .addr B195_A272             ; A1D9
B195_A1DB:
    .addr B195_A1F1             ; A1DB
    .byte $18,$01,$80,$FF,$00,$00,$04
B195_A1E4:
    JSR ClearObject             ; A1E4
    LDA #$70                    ; A1E7
    STA LeftSightY              ; A1E9
    JSR SpawnType7InSlot24      ; A1EC
    RTS                         ; A1EF
B195_A1F0:
    RTS                         ; A1F0
B195_A1F1:
    JSR PlaceObjectAtBand64Mark ; A1F1
    JSR SetRisingVelocity       ; A1F4
    LDA ObjYLo,X                ; A1F7
    CMP #$30                    ; A1FA
    BCC B195_A1E4               ; A1FC
    LDA PadPressed              ; A1FE
    AND #$80                    ; A200
    BEQ B195_A1F0               ; A202
    LDA ObjHitBy,X              ; A204
    AND #$40                    ; A207
    BEQ B195_A221               ; A209
    STX HitSourceSlot           ; A20B
    LDA ObjHitBy,X              ; A20E
    AND #$3F                    ; A211
    TAY                         ; A213
    LDA ObjHitClass,Y           ; A214
    AND #$0F                    ; A217
    CMP #$03                    ; A219
    BEQ B195_A236               ; A21B
    CMP #$04                    ; A21D
    BEQ B195_A254               ; A21F
B195_A221:
    LDA #$11                    ; A221
    STA SndRequest              ; A223
    LDA #$02                    ; A226
    STA ObjAction,X             ; A228
    LDA ObjConvert,X            ; A22B
    AND #$8F                    ; A22E
    ORA #$A0                    ; A230
    STA ObjConvert,X            ; A232
    RTS                         ; A235
B195_A236:
    LDA #$12                    ; A236
    STA SndRequest              ; A238
    JSR RemoveHitPair           ; A23B
    LDA #$0A                    ; A23E
    JSR SpawnTypeAAtObject      ; A240
    LDA #$70                    ; A243
    STA LeftSightY              ; A245
    JSR SpawnType7InSlot24      ; A248
    LDA #$01                    ; A24B
    STA PointsToAdd             ; A24D
    JSR AddToRoundScore         ; A250
    RTS                         ; A253
B195_A254:
    LDA #$12                    ; A254
    STA SndRequest              ; A256
    JSR RemoveHitPair           ; A259
    LDA #$0B                    ; A25C
    JSR SpawnTypeAAtObject      ; A25E
    LDA #$70                    ; A261
    STA LeftSightY              ; A263
    JSR SpawnType7InSlot24      ; A266
    LDA #$03                    ; A269
    STA PointsToAdd             ; A26B
    JSR AddToRoundScore         ; A26E
    RTS                         ; A271
B195_A272:
; data region $32A272-$32A272 (table): bank 195 $A272: low byte of the handler word $A27B at +0 of action record $A272 (object type 7, group 0, set 0, action 2: entry 2 of action list $A1D5), read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A273 at $EEBC; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A27B runs), so this byte is really read; it is also the discarded read after the RTS at $A271, which is why its own flag proves nothing
    .addr B195_A27B             ; A272
    .byte $18,$01,$00,$00,$00,$00,$05
B195_A27B:
    JSR CheckObjectAnimEnd      ; A27B
    BNE B195_A28B               ; A27E
    JSR ClearObject             ; A280
    LDA #$70                    ; A283
    STA LeftSightY              ; A285
    JSR SpawnType7InSlot24      ; A288
B195_A28B:
    RTS                         ; A28B
B195_A28C:
; data region $32A28C-$32A28C (table): bank 195 $A28C: low byte of the handler word $A295 at +0 of action record $A28C (object type 7, group 0, set 0, action 0: entry 0 of action list $A1D5), read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A28D at $EEBC; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A295 runs), so this byte is really read; it is also the discarded read after the RTS at $A28B, which is why its own flag proves nothing
    .addr B195_A295             ; A28C
    .byte $18,$01,$00,$00,$00,$00
; data region $32A294-$32A294 (unused): frame list (+8, one frame $04) of type 7's action-0 record $A28C (handler $A295): on its first run, which comes after EVTCVTFun and before AllEVTActFunBanked in the frame loop, the handler sets ObjAction 1 and ObjConvert $A0 (bit 6 clear), so EVTActFun (needs bit 6) never reads this list; the next conversion loads the action-1 record
    .byte $04
B195_A295:
    LDA #$01                    ; A295
    STA ObjAction,X             ; A297
    LDA ObjConvert,X            ; A29A
    AND #$8F                    ; A29D
    ORA #$A0                    ; A29F
    STA ObjConvert,X            ; A2A1
    RTS                         ; A2A4
B195_A2A5:
; data region $32A2A5-$32A2A5 (table): bank 195 $A2A5: low byte of entry 0 (word $A2A7, the set list) of the group list $A2A5 of object type 8 (type table $A001 entry 8), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A2A6 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A2A4, so its own flag proves nothing
    .addr B195_A2A7             ; A2A5
B195_A2A7:
    .addr B195_A2A9             ; A2A7
B195_A2A9:
    .addr B195_A360             ; A2A9
    .addr B195_A2AF             ; A2AB
    .addr B195_A346             ; A2AD
B195_A2AF:
    .addr B195_A2C5             ; A2AF
    .byte $18,$01,$80,$FF,$00,$00,$04
B195_A2B8:
    JSR ClearObject             ; A2B8
    LDA #$70                    ; A2BB
    STA RightSightY             ; A2BD
    JSR SpawnType8InSlot25      ; A2C0
    RTS                         ; A2C3
B195_A2C4:
    RTS                         ; A2C4
B195_A2C5:
    JSR PlaceObjectAtBand96Mark ; A2C5
    JSR SetRisingVelocity       ; A2C8
    LDA ObjYLo,X                ; A2CB
    CMP #$30                    ; A2CE
    BCC B195_A2B8               ; A2D0
    LDA PadPressed              ; A2D2
    AND #$40                    ; A2D4
    BEQ B195_A2C4               ; A2D6
    LDA ObjHitBy,X              ; A2D8
    AND #$40                    ; A2DB
    BEQ B195_A2F5               ; A2DD
    STX HitSourceSlot           ; A2DF
    LDA ObjHitBy,X              ; A2E2
    AND #$3F                    ; A2E5
    TAY                         ; A2E7
    LDA ObjHitClass,Y           ; A2E8
    AND #$0F                    ; A2EB
    CMP #$03                    ; A2ED
    BEQ B195_A30A               ; A2EF
    CMP #$04                    ; A2F1
    BEQ B195_A328               ; A2F3
B195_A2F5:
    LDA #$11                    ; A2F5
    STA SndRequest              ; A2F7
    LDA #$02                    ; A2FA
    STA ObjAction,X             ; A2FC
    LDA ObjConvert,X            ; A2FF
    AND #$8F                    ; A302
    ORA #$A0                    ; A304
    STA ObjConvert,X            ; A306
    RTS                         ; A309
B195_A30A:
    LDA #$12                    ; A30A
    STA SndRequest              ; A30C
    JSR RemoveHitPair           ; A30F
    LDA #$0A                    ; A312
    JSR SpawnTypeAAtObject      ; A314
    LDA #$70                    ; A317
    STA RightSightY             ; A319
    JSR SpawnType8InSlot25      ; A31C
    LDA #$01                    ; A31F
    STA PointsToAdd             ; A321
    JSR AddToRoundScore         ; A324
    RTS                         ; A327
B195_A328:
    LDA #$12                    ; A328
    STA SndRequest              ; A32A
    JSR RemoveHitPair           ; A32D
    LDA #$0B                    ; A330
    JSR SpawnTypeAAtObject      ; A332
    LDA #$70                    ; A335
    STA RightSightY             ; A337
    JSR SpawnType8InSlot25      ; A33A
    LDA #$03                    ; A33D
    STA PointsToAdd             ; A33F
    JSR AddToRoundScore         ; A342
    RTS                         ; A345
B195_A346:
; data region $32A346-$32A346 (table): first byte of a data block right after an RTS: the word at file $32A2AD points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B195_A34F             ; A346
    .byte $18,$01,$00,$00,$00,$00,$05
B195_A34F:
    JSR CheckObjectAnimEnd      ; A34F
    BNE B195_A35F               ; A352
    JSR ClearObject             ; A354
    LDA #$70                    ; A357
    STA RightSightY             ; A359
    JSR SpawnType8InSlot25      ; A35C
B195_A35F:
    RTS                         ; A35F
B195_A360:
; data region $32A360-$32A360 (table): bank 195 $A360: low byte of the handler word $A369 at +0 of action record $A360 (object type 8, group 0, set 0, action 0: entry 0 of action list $A2A9), read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A361 at $EEBC; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A369 runs), so this byte is really read; it is also the discarded read after the RTS at $A35F, which is why its own flag proves nothing
    .addr B195_A369             ; A360
    .byte $18,$01,$00,$00,$00,$00
; data region $32A368-$32A368 (unused): frame list (+8, one frame $04) of type 8's action-0 record $A360 (handler $A369): on its first run, which comes after EVTCVTFun and before AllEVTActFunBanked in the frame loop, the handler sets ObjAction 1 and ObjConvert $A0 (bit 6 clear), so EVTActFun (needs bit 6) never reads this list; the next conversion loads the action-1 record
    .byte $04
B195_A369:
    LDA #$01                    ; A369
    STA ObjAction,X             ; A36B
    LDA ObjConvert,X            ; A36E
    AND #$8F                    ; A371
    ORA #$A0                    ; A373
    STA ObjConvert,X            ; A375
    RTS                         ; A378
B195_A379:
; data region $32A379-$32A379 (table): bank 195 $A379: low byte of entry 0 (word $A37B, the set list) of the group list $A379 of object type 9 (type table $A001 entry 9), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A37A at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A378, so its own flag proves nothing
    .addr B195_A37B             ; A379
B195_A37B:
    .addr B195_A37D             ; A37B
B195_A37D:
    .addr B195_A37F             ; A37D
B195_A37F:
    .addr B195_A38A             ; A37F
    .byte $10,$03,$00,$00,$00,$00,$0B,$0C,$0D
B195_A38A:
    JSR CheckObjectAnimEnd      ; A38A
    BNE B195_A393               ; A38D
    JSR ClearObject             ; A38F
    RTS                         ; A392
B195_A393:
    RTS                         ; A393
B195_A394:
; data region $32A394-$32A394 (table): bank 195 $A394: low byte of entry 0 (word $A396, the set list) of the group list $A394 of object type 10 (type table $A001 entry 10), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A395 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A393, so its own flag proves nothing
    .addr B195_A396             ; A394
B195_A396:
    .addr B195_A398             ; A396
B195_A398:
    .addr B195_A39A             ; A398
B195_A39A:
    .addr B195_A3A3             ; A39A
    .byte $20,$01,$00,$00,$00,$00,$09
B195_A3A3:
    JSR CheckObjectAnimEnd      ; A3A3
    BNE B195_A3AC               ; A3A6
    JSR ClearObject             ; A3A8
    RTS                         ; A3AB
B195_A3AC:
    RTS                         ; A3AC
B195_A3AD:
; data region $32A3AD-$32A3AD (table): bank 195 $A3AD: low byte of entry 0 (word $A3AF, the set list) of the group list $A3AD of object type 11 (type table $A001 entry 11), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A3AE at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A3AC, so its own flag proves nothing
    .addr B195_A3AF             ; A3AD
B195_A3AF:
    .addr B195_A3B1             ; A3AF
B195_A3B1:
    .addr B195_A3B3             ; A3B1
B195_A3B3:
    .addr B195_A3BC             ; A3B3
    .byte $20,$01,$00,$00,$00,$00,$0A
B195_A3BC:
    JSR CheckObjectAnimEnd      ; A3BC
    BNE B195_A3C5               ; A3BF
    JSR ClearObject             ; A3C1
    RTS                         ; A3C4
B195_A3C5:
    RTS                         ; A3C5
B195_A3C6:
; data region $32A3C6-$32A3C6 (table): bank 195 $A3C6: low byte of entry 0 (word $A3C8, the set list) of the group list $A3C6 of object type 12 (type table $A001 entry 12), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A3C7 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A3C5, so its own flag proves nothing
    .addr B195_A3C8             ; A3C6
B195_A3C8:
    .addr B195_A3CA             ; A3C8
B195_A3CA:
    .addr B195_A3CC             ; A3CA
B195_A3CC:
    .addr B195_A3D8             ; A3CC
    .byte $18,$04,$00,$00,$00,$00,$0E,$FF,$0E,$FF
B195_A3D8:
    RTS                         ; A3D8
B195_A3D9:
; data region $32A3D9-$32A3D9 (table): bank 195 $A3D9: low byte of entry 0 (word $A3DB, the set list) of the group list $A3D9 of object type 13 (type table $A001 entry 13), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A3DA at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A3D8, so its own flag proves nothing
    .addr B195_A3DB             ; A3D9
B195_A3DB:
    .addr B195_A3DD             ; A3DB
B195_A3DD:
    .addr B195_A3DF             ; A3DD
B195_A3DF:
    .addr B195_A3EF             ; A3DF
    .byte $18,$08,$00,$00,$00,$00,$00,$01,$00,$01,$00,$01,$00,$01
B195_A3EF:
    JSR CheckObjectAnimEnd      ; A3EF
    BNE B195_A3FA               ; A3F2
    JSR ClearObject             ; A3F4
    JSR FinishRound             ; A3F7
B195_A3FA:
    RTS                         ; A3FA
B195_A3FB:
; data region $32A3FB-$32A3FB (table): bank 195 $A3FB: low byte of entry 0 (word $A3FD, the set list) of the group list $A3FB of object type 14 (type table $A001 entry 14), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A3FC at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A3FA, so its own flag proves nothing
    .addr B195_A3FD             ; A3FB
B195_A3FD:
    .addr B195_A3FF             ; A3FD
B195_A3FF:
    .addr B195_A401             ; A3FF
B195_A401:
    .addr B195_A411             ; A401
    .byte $10,$08,$00,$00,$00,$00,$1E
; data region $32A40A-$32A410 (unused): frames 1-7 of the 8-entry frame list of the pause object's (type $0E) action record $A401 (ticks $10): the object gets EVTActFun on two frames at most (the frame after SpawnPauseObject and the next, when its handler sets PauseState $80), then HandlePause loops at $ED22 without the object update until Start, and the handler clears the object ($A415) on the first frame after; ObjAnimTick never reaches $10, so only frame 0 ($A409) is read
    .byte $FF,$1E,$FF,$1E,$FF,$1E,$FF
B195_A411:
    LDA PauseState              ; A411
    BNE B195_A419               ; A413
    JSR ClearObject             ; A415
    RTS                         ; A418
B195_A419:
    LDA #$80                    ; A419
    STA ObjMoveMask,X           ; A41B
    LDA #$80                    ; A41E
    STA ObjDispY,X              ; A420
    LDA #$68                    ; A423
    STA ObjDispX,X              ; A425
    LDA ObjFrame,X              ; A428
    CMP #$FF                    ; A42B
    BEQ B195_A433               ; A42D
    LDA #$80                    ; A42F
    STA PauseState              ; A431
B195_A433:
    RTS                         ; A433
B195_A434:
; data region $32A434-$32A434 (table): bank 195 $A434: low byte of entry 0 (word $A436, the set list) of the group list $A434 of object type 15 (type table $A001 entry 15), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A435 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A433, so its own flag proves nothing
    .addr B195_A436             ; A434
B195_A436:
    .addr B195_A438             ; A436
B195_A438:
    .addr B195_A43A             ; A438
B195_A43A:
    .addr B195_A443             ; A43A
    .byte $10,$01,$00,$00,$00,$00,$12
B195_A443:
    LDA PadPressed              ; A443
    AND #$80                    ; A445
    BEQ B195_A454               ; A447
    JSR ClearObject             ; A449
    LDA #$FE                    ; A44C
    STA SndRequest              ; A44E
    JMP ReturnToMenu            ; A451
B195_A454:
    RTS                         ; A454
B195_A455:
; data region $32A455-$32A455 (table): bank 195 $A455: low byte of entry 0 (word $A457, the set list) of the group list $A455 of object type 16 (type table $A001 entry 16), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A456 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A454, so its own flag proves nothing
    .addr B195_A457             ; A455
B195_A457:
    .addr B195_A459             ; A457
B195_A459:
    .addr B195_A46D             ; A459
    .addr B195_A477             ; A45B
    .addr B195_A481             ; A45D
    .addr B195_A48B             ; A45F
    .addr B195_A495             ; A461
; data region $32A463-$32A46C (table): entries 5-9 of the digit object's (type $10) action table $A459, read by EVTCVTFun with ObjAction = DigitValue (record byte 1 of SpawnDigitObject/SpawnDigitObjectAlt: a decimal digit 0-9 of a round score, or the level number + 1)
    .addr B195_A49F             ; A463
    .addr B195_A4A9             ; A465
    .addr B195_A4B3             ; A467
    .addr B195_A4BD             ; A469
    .addr B195_A4C7             ; A46B
B195_A46D:
    .addr B195_A476             ; A46D
    .byte $10,$01,$00,$00,$00,$00,$13
B195_A476:
    RTS                         ; A476
B195_A477:
; data region $32A477-$32A477 (table): bank 195 $A477: low byte of the handler word $A480 at +0 of action record $A477 (object type 16, group 0, set 0, action 1: entry 1 of action list $A459), read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A478 at $EEBC; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A480 runs), so this byte is really read; it is also the discarded read after the RTS at $A476, which is why its own flag proves nothing
    .addr B195_A480             ; A477
    .byte $10,$01,$00,$00,$00,$00,$14
B195_A480:
    RTS                         ; A480
B195_A481:
; data region $32A481-$32A481 (table): bank 195 $A481: first byte (low byte of the handler word $A48A) of the action-2 record $A481 of the digit object (type $10), entry 2 (word at $A45D) of its action list $A459; read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A482; ObjAction of a digit object is DigitValue (record byte 1 of SpawnDigitObject/SpawnDigitObjectAlt: a decimal digit 0-9 of a round score, or the level number + 1), so the record is read when a digit object shows 2; the rest of the record is noted at $A482; no digit 2 was shown in the recordings (the list entry $A45D is unread too), and its only flag in the recordings is the discarded read after the RTS at $A480
    .addr B195_A48A             ; A481
    .byte $10,$01,$00,$00,$00,$00,$15
B195_A48A:
; data region $32A48A-$32A48A (code): handler of digit 2's action record $A481: a lone RTS, run through JMP ($0004) in EVTRunFun
    RTS                         ; A48A
B195_A48B:
; data region $32A48B-$32A493 (table): action record $A48B of digit 3 (handler $A494, ticks, count 1, frame $16), read by EVTCVTFun/EVTActFun when a digit object shows 3
    .addr B195_A494             ; A48B
    .byte $10,$01,$00,$00,$00,$00,$16
B195_A494:
; data region $32A494-$32A494 (code): handler of digit 3's action record $A48B: a lone RTS, run through JMP ($0004) in EVTRunFun
    RTS                         ; A494
B195_A495:
    .addr B195_A49E             ; A495
    .byte $10,$01,$00,$00,$00,$00,$17
B195_A49E:
    RTS                         ; A49E
B195_A49F:
; data region $32A49F-$32A49F (table): bank 195 $A49F: first byte (low byte of the handler word $A4A8) of the action-5 record $A49F of the digit object (type $10), entry 5 (word at $A463) of its action list $A459; read by EVTCVTFun $EEB6 (LDA ($04),Y with Y = 0) just before the high byte $A4A0; ObjAction of a digit object is DigitValue (a decimal digit 0-9, see $A463), so the record is read when a digit object shows 5; the rest of the record is noted at $A4A0; no digit 5 was shown in the recordings, and its only flag in the recordings is the discarded read after the RTS at $A49E
    .addr B195_A4A8             ; A49F
    .byte $10,$01,$00,$00,$00,$00,$18
B195_A4A8:
; data region $32A4A8-$32A4A8 (code): handler of digit 5's action record $A49F: a lone RTS, run through JMP ($0004) in EVTRunFun
    RTS                         ; A4A8
B195_A4A9:
; data region $32A4A9-$32A4B1 (table): action record $A4A9 of digit 6 (frame $19), read by EVTCVTFun/EVTActFun when a digit object shows 6
    .addr B195_A4B2             ; A4A9
    .byte $10,$01,$00,$00,$00,$00,$19
B195_A4B2:
; data region $32A4B2-$32A4B2 (code): handler of digit 6's action record: a lone RTS, run through JMP ($0004) in EVTRunFun
    RTS                         ; A4B2
B195_A4B3:
; data region $32A4B3-$32A4BB (table): action record $A4B3 of digit 7 (frame $1A), read by EVTCVTFun/EVTActFun when a digit object shows 7
    .addr B195_A4BC             ; A4B3
    .byte $10,$01,$00,$00,$00,$00,$1A
B195_A4BC:
; data region $32A4BC-$32A4BC (code): handler of digit 7's action record: a lone RTS, run through JMP ($0004) in EVTRunFun
    RTS                         ; A4BC
B195_A4BD:
; data region $32A4BD-$32A4C5 (table): action record $A4BD of digit 8 (frame $1B), read by EVTCVTFun/EVTActFun when a digit object shows 8
    .addr B195_A4C6             ; A4BD
    .byte $10,$01,$00,$00,$00,$00,$1B
B195_A4C6:
; data region $32A4C6-$32A4C6 (code): handler of digit 8's action record: a lone RTS, run through JMP ($0004) in EVTRunFun
    RTS                         ; A4C6
B195_A4C7:
; data region $32A4C7-$32A4CF (table): action record $A4C7 of digit 9 (frame $1C), read by EVTCVTFun/EVTActFun when a digit object shows 9
    .addr B195_A4D0             ; A4C7
    .byte $10,$01,$00,$00,$00,$00,$1C
B195_A4D0:
; data region $32A4D0-$32A4D0 (code): handler of digit 9's action record: a lone RTS, run through JMP ($0004) in EVTRunFun
    RTS                         ; A4D0
B195_A4D1:
    .addr B195_A4D3             ; A4D1
B195_A4D3:
    .addr B195_A4D5             ; A4D3
B195_A4D5:
    .addr B195_A4D7             ; A4D5
B195_A4D7:
    .addr B195_A4E5             ; A4D7
    .byte $10,$06,$00,$00,$00,$00,$10,$FF,$10,$FF,$10,$FF
B195_A4E5:
    JSR CheckObjectAnimEnd      ; A4E5
    BNE B195_A4F0               ; A4E8
    JSR ClearObject             ; A4EA
    JSR SpawnType12Object       ; A4ED
B195_A4F0:
    RTS                         ; A4F0
B195_A4F1:
; data region $32A4F1-$32A4F1 (table): bank 195 $A4F1: low byte of entry 0 (word $A4F3, the set list) of the group list $A4F1 of object type 18 (type table $A001 entry 18), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A4F2 at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A4F0, so its own flag proves nothing
    .addr B195_A4F3             ; A4F1
B195_A4F3:
    .addr B195_A4F5             ; A4F3
B195_A4F5:
    .addr B195_A4F7             ; A4F5
B195_A4F7:
    .addr B195_A505             ; A4F7
    .byte $10,$06,$00,$00,$00,$00,$11,$FF,$11,$FF,$11,$FF
B195_A505:
    JSR CheckObjectAnimEnd      ; A505
    BNE B195_A519               ; A508
    STX SavedObjSlot            ; A50A
    JSR ClearObjectsAndSprites  ; A50D
    LDA SavedObjSlot            ; A510
    TAX                         ; A513
    LDA #$43                    ; A514
    JSR SetStateMajor           ; A516
B195_A519:
    RTS                         ; A519
B195_A51A:
; data region $32A51A-$32A51A (table): bank 195 $A51A: low byte of entry 0 (word $A51C, the set list) of the group list $A51A of object type 19 (type table $A001 entry 19), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A51B at $EE89, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A519, so its own flag proves nothing
    .addr B195_A51C             ; A51A
B195_A51C:
    .addr B195_A51E             ; A51C
B195_A51E:
    .addr B195_A520             ; A51E
B195_A520:
    .addr B195_A529             ; A520
    .byte $10,$01,$00,$00,$00,$00,$03
B195_A529:
    RTS                         ; A529
B195_A52A:
; data region $32A52A-$32A52A (table): bank 195 $A52A: low byte of the word $A52C at $A52A, entry 0 of the group list of object type $14 (entry 20, word at $A029, of the type table $A001), read by EVTCVTFun $EE84 (LDA ($02),Y with Y = 2 * (ObjAnimSet >> 4)) just before the high byte $A52B at $EE89; a type-$14 object is created by SpawnType14Object ($B442, called from StartNextLevel at $AA40 after a passed level), which the recordings never reached; the rest of the type's tables is noted at $A52B; its only flag in the recordings is the discarded read after the RTS at $A529
    .byte $2C
; data region $32A52B-$32A53F (table): object type $14's tables (entry 20 of the type table $A001 -> $A52A): rest of the per-type word, state table $A52C, action table $A52E, action record $A530 (handler $A540, ticks $20, 8 frames: list $A538-$A53F of $0F/$FF), read by EVTCVTFun and EVTActFun when the object spawned by SpawnType14Object ($B442, from StartNextLevel $AA40 after a passed level) runs
    .byte $A5,$2E,$A5,$30,$A5,$40,$A5,$20,$08,$00,$00,$00,$00,$0F,$FF,$0F
    .byte $FF,$0F,$FF,$0F,$FF
; data region $32A540-$32A55D (code): handler of object type $14 ($A540-$A55D): at the end of its animation (CheckObjectAnimEnd) ClearObject, then state $41 (next level), or when LevelNumber is 9 JSR $AB7E and state $47; run through JMP ($0004) in EVTRunFun
    JSR CheckObjectAnimEnd      ; A540
    BNE B195_A554               ; A543
    JSR ClearObject             ; A545
    LDA LevelNumber             ; A548
    CMP #$09                    ; A54B
    BEQ B195_A555               ; A54D
    LDA #$41                    ; A54F
    JSR SetStateMajor           ; A551
B195_A554:
    RTS                         ; A554
B195_A555:
    JSR DrawGameEndBlock        ; A555
    LDA #$47                    ; A558
    JSR SetStateMajor           ; A55A
    RTS                         ; A55D
B195_A55E:
    .addr B195_A560             ; A55E
B195_A560:
    .addr B195_A562             ; A560
B195_A562:
    .addr B195_A564             ; A562
B195_A564:
    .addr B195_A56D             ; A564
    .byte $80,$01,$00,$00,$00,$00,$20
B195_A56D:
    JSR CheckObjectAnimEnd      ; A56D
    BNE B195_A57F               ; A570
    STX SavedObjSlot            ; A572
    JSR ClearObjectsAndSprites  ; A575
    LDA SavedObjSlot            ; A578
    TAX                         ; A57B
    JSR CheckBestRoundPasses    ; A57C
B195_A57F:
    RTS                         ; A57F
LoadTypeMotionSet1:
; evidence: reads bytes 2-7 of the type record (table $B05F by $0D46,X) into $0A58/$0A76/$0A94/$09FE/$0A1C/$0A3A, then ClearObjectAccelX
    LDA ObjInitByte15,X         ; A580
    ASL A                       ; A583
    TAY                         ; A584
    LDA B195_B05F,Y             ; A585
    STA $00                     ; A588
    LDA B195_B05F+1,Y           ; A58A
    STA $01                     ; A58D
    LDY #$02                    ; A58F
    LDA ($00),Y                 ; A591
    STA ObjSpeedXFrac,X         ; A593
    INY                         ; A596
    LDA ($00),Y                 ; A597
    STA ObjSpeedXLo,X           ; A599
    INY                         ; A59C
    LDA ($00),Y                 ; A59D
    STA ObjSpeedXHi,X           ; A59F
    INY                         ; A5A2
    LDA ($00),Y                 ; A5A3
    STA ObjSpeedYFrac,X         ; A5A5
    INY                         ; A5A8
    LDA ($00),Y                 ; A5A9
    STA ObjSpeedYLo,X           ; A5AB
    INY                         ; A5AE
    LDA ($00),Y                 ; A5AF
    STA ObjSpeedYHi,X           ; A5B1
    JSR ClearObjectAccelX       ; A5B4
    RTS                         ; A5B7
LoadTypeFields8to10:
; evidence: reads bytes 8-10 of the type record into $0E18/$0E36/$0E54
    LDA ObjInitByte15,X         ; A5B8
    ASL A                       ; A5BB
    TAY                         ; A5BC
    LDA B195_B05F,Y             ; A5BD
    STA $00                     ; A5C0
    LDA B195_B05F+1,Y           ; A5C2
    STA $01                     ; A5C5
    LDY #$08                    ; A5C7
    LDA ($00),Y                 ; A5C9
    STA ObjAccelYFrac,X         ; A5CB
    INY                         ; A5CE
    LDA ($00),Y                 ; A5CF
    STA ObjAccelYLo,X           ; A5D1
    INY                         ; A5D4
    LDA ($00),Y                 ; A5D5
    STA ObjAccelYHi,X           ; A5D7
    RTS                         ; A5DA
LoadTypeMotionSet2:
; evidence: reads bytes 13-18 of the type record into the same six fields as A580, then clears X and Y accel
    LDA ObjInitByte15,X         ; A5DB
    ASL A                       ; A5DE
    TAY                         ; A5DF
    LDA B195_B05F,Y             ; A5E0
    STA $00                     ; A5E3
    LDA B195_B05F+1,Y           ; A5E5
    STA $01                     ; A5E8
    LDY #$0D                    ; A5EA
    LDA ($00),Y                 ; A5EC
    STA ObjSpeedXFrac,X         ; A5EE
    INY                         ; A5F1
    LDA ($00),Y                 ; A5F2
    STA ObjSpeedXLo,X           ; A5F4
    INY                         ; A5F7
    LDA ($00),Y                 ; A5F8
    STA ObjSpeedXHi,X           ; A5FA
    INY                         ; A5FD
    LDA ($00),Y                 ; A5FE
    STA ObjSpeedYFrac,X         ; A600
    INY                         ; A603
    LDA ($00),Y                 ; A604
    STA ObjSpeedYLo,X           ; A606
    INY                         ; A609
    LDA ($00),Y                 ; A60A
    STA ObjSpeedYHi,X           ; A60C
    JSR ClearObjectAccelX       ; A60F
    JSR ClearObjectAccelY       ; A612
    RTS                         ; A615
SpawnType5AtTypePos:
; evidence: spawn template type 5, X/Y from bytes 11-12 of the current object's type record
    LDA #$05                    ; A616
    STA SpawnType               ; A618
    LDA #$2A                    ; A61B
    STA SpawnSpriteAttr         ; A61D
    LDA #$05                    ; A620
    STA SpawnHitClass           ; A622
    LDA #$00                    ; A625
    STA SpawnAction             ; A627
    LDA ObjInitByte15,X         ; A62A
    ASL A                       ; A62D
    TAY                         ; A62E
    LDA B195_B05F,Y             ; A62F
    STA $00                     ; A632
    LDA B195_B05F+1,Y           ; A634
    STA $01                     ; A637
    LDY #$0B                    ; A639
    LDA ($00),Y                 ; A63B
    STA SpawnX                  ; A63D
    INY                         ; A640
    LDA ($00),Y                 ; A641
    STA SpawnY                  ; A643
    LDA #$00                    ; A646
    STA SpawnXHi                ; A648
    STA SpawnYHi                ; A64B
    LDA #$00                    ; A64E
    STA SpawnAnimSet            ; A650
    LDA #$00                    ; A653
    STA SpawnAngle              ; A655
    LDA #$00                    ; A658
    STA SpawnFlags              ; A65A
    LDA #$FF                    ; A65D
    STA SpawnHealth             ; A65F
    LDA #$00                    ; A662
    STA SpawnDamage             ; A664
    LDA #$0A                    ; A667
    STA SpawnProBank            ; A669
    LDA #$0E                    ; A66C
    STA SpawnFrameBank          ; A66E
    LDA ObjInitByte15,X         ; A671
    STA SpawnByte15             ; A674
    LDA #$82                    ; A677
    STA $04                     ; A679
    LDA #$0F                    ; A67B
    STA $05                     ; A67D
    JSR SpawnObjectSlots1to19   ; A67F
    RTS                         ; A682
SpawnType6AtTypePos:
; evidence: spawn template type 6, X/Y from bytes 11-12 of the type record
    LDA #$06                    ; A683
    STA SpawnType               ; A685
    LDA #$2A                    ; A688
    STA SpawnSpriteAttr         ; A68A
    LDA #$06                    ; A68D
    STA SpawnHitClass           ; A68F
    LDA #$00                    ; A692
    STA SpawnAction             ; A694
    LDA ObjInitByte15,X         ; A697
    ASL A                       ; A69A
    TAY                         ; A69B
    LDA B195_B05F,Y             ; A69C
    STA $00                     ; A69F
    LDA B195_B05F+1,Y           ; A6A1
    STA $01                     ; A6A4
    LDY #$0B                    ; A6A6
    LDA ($00),Y                 ; A6A8
    STA SpawnX                  ; A6AA
    INY                         ; A6AD
    LDA ($00),Y                 ; A6AE
    STA SpawnY                  ; A6B0
    LDA #$00                    ; A6B3
    STA SpawnXHi                ; A6B5
    STA SpawnYHi                ; A6B8
    LDA #$00                    ; A6BB
    STA SpawnAnimSet            ; A6BD
    LDA #$00                    ; A6C0
    STA SpawnAngle              ; A6C2
    LDA #$00                    ; A6C5
    STA SpawnFlags              ; A6C7
    LDA #$FF                    ; A6CA
    STA SpawnHealth             ; A6CC
    LDA #$00                    ; A6CF
    STA SpawnDamage             ; A6D1
    LDA #$0A                    ; A6D4
    STA SpawnProBank            ; A6D6
    LDA #$0E                    ; A6D9
    STA SpawnFrameBank          ; A6DB
    LDA ObjInitByte15,X         ; A6DE
    STA SpawnByte15             ; A6E1
    LDA #$82                    ; A6E4
    STA $04                     ; A6E6
    LDA #$0F                    ; A6E8
    STA $05                     ; A6EA
    JSR SpawnObjectSlots1to19   ; A6EC
    RTS                         ; A6EF
SpawnType7InSlot24:
; evidence: spawn template type 7 at X $68, Y $057B into slots 24-25
    LDA #$07                    ; A6F0
    STA SpawnType               ; A6F2
    LDA #$2A                    ; A6F5
    STA SpawnSpriteAttr         ; A6F7
    LDA #$01                    ; A6FA
    STA SpawnHitClass           ; A6FC
    LDA SightAction             ; A6FF
    STA SpawnAction             ; A702
    LDA #$68                    ; A705
    STA SpawnX                  ; A707
    LDA LeftSightY              ; A70A
    STA SpawnY                  ; A70D
    LDA #$00                    ; A710
    STA SpawnXHi                ; A712
    STA SpawnYHi                ; A715
    LDA #$00                    ; A718
    STA SpawnAnimSet            ; A71A
    LDA #$00                    ; A71D
    STA SpawnAngle              ; A71F
    LDA #$00                    ; A722
    STA SpawnFlags              ; A724
    LDA #$FF                    ; A727
    STA SpawnHealth             ; A729
    LDA #$00                    ; A72C
    STA SpawnDamage             ; A72E
    LDA #$0A                    ; A731
    STA SpawnProBank            ; A733
    LDA #$0E                    ; A736
    STA SpawnFrameBank          ; A738
    LDA #$00                    ; A73B
    STA SpawnByte15             ; A73D
    LDA #$82                    ; A740
    STA $04                     ; A742
    LDA #$0F                    ; A744
    STA $05                     ; A746
    JSR SpawnObjectSlots24to25  ; A748
    RTS                         ; A74B
SpawnType8InSlot25:
; evidence: spawn template type 8 at X $98, Y $057C into slots 24-25
    LDA #$08                    ; A74C
    STA SpawnType               ; A74E
    LDA #$2A                    ; A751
    STA SpawnSpriteAttr         ; A753
    LDA #$02                    ; A756
    STA SpawnHitClass           ; A758
    LDA SightAction             ; A75B
    STA SpawnAction             ; A75E
    LDA #$98                    ; A761
    STA SpawnX                  ; A763
    LDA RightSightY             ; A766
    STA SpawnY                  ; A769
    LDA #$00                    ; A76C
    STA SpawnXHi                ; A76E
    STA SpawnYHi                ; A771
    LDA #$00                    ; A774
    STA SpawnAnimSet            ; A776
    LDA #$00                    ; A779
    STA SpawnAngle              ; A77B
    LDA #$00                    ; A77E
    STA SpawnFlags              ; A780
    LDA #$FF                    ; A783
    STA SpawnHealth             ; A785
    LDA #$00                    ; A788
    STA SpawnDamage             ; A78A
    LDA #$0A                    ; A78D
    STA SpawnProBank            ; A78F
    LDA #$0E                    ; A792
    STA SpawnFrameBank          ; A794
    LDA #$00                    ; A797
    STA SpawnByte15             ; A799
    LDA #$82                    ; A79C
    STA $04                     ; A79E
    LDA #$0F                    ; A7A0
    STA $05                     ; A7A2
    JSR SpawnObjectSlots24to25  ; A7A4
    RTS                         ; A7A7
RemoveHitPair:
; evidence: ClearObject on slot Y, spawns type 9 at object $0579's position, then ClearObject on $0579
    TYA                         ; A7A8
    TAX                         ; A7A9
    JSR ClearObject             ; A7AA
    LDA HitSourceSlot           ; A7AD
    TAX                         ; A7B0
    JSR SpawnType9AtObject      ; A7B1
    JSR ClearObject             ; A7B4
    RTS                         ; A7B7
SpawnType9AtObject:
; evidence: spawn template type 9 at object X's position ($0878,X/$08D2,X), slots 20-23
    LDA #$09                    ; A7B8
    STA SpawnType               ; A7BA
    LDA #$2A                    ; A7BD
    STA SpawnSpriteAttr         ; A7BF
    LDA #$00                    ; A7C2
    STA SpawnHitClass           ; A7C4
    LDA #$00                    ; A7C7
    STA SpawnAction             ; A7C9
    LDA ObjXLo,X                ; A7CC
    STA SpawnX                  ; A7CF
    LDA ObjYLo,X                ; A7D2
    STA SpawnY                  ; A7D5
    LDA #$00                    ; A7D8
    STA SpawnXHi                ; A7DA
    STA SpawnYHi                ; A7DD
    LDA #$00                    ; A7E0
    STA SpawnAnimSet            ; A7E2
    LDA #$00                    ; A7E5
    STA SpawnAngle              ; A7E7
    LDA #$00                    ; A7EA
    STA SpawnFlags              ; A7EC
    LDA #$FF                    ; A7EF
    STA SpawnHealth             ; A7F1
    LDA #$00                    ; A7F4
    STA SpawnDamage             ; A7F6
    LDA #$0A                    ; A7F9
    STA SpawnProBank            ; A7FB
    LDA #$0E                    ; A7FE
    STA SpawnFrameBank          ; A800
    LDA #$00                    ; A803
    STA SpawnByte15             ; A805
    LDA #$82                    ; A808
    STA $04                     ; A80A
    LDA #$0F                    ; A80C
    STA $05                     ; A80E
    JSR SpawnObjectSlots20to23  ; A810
    RTS                         ; A813
SpawnTypeAAtObject:
; evidence: spawn template with type in A at object X's position, slots 20-23
    STA SpawnType               ; A814
    LDA #$2A                    ; A817
    STA SpawnSpriteAttr         ; A819
    LDA #$00                    ; A81C
    STA SpawnHitClass           ; A81E
    LDA #$00                    ; A821
    STA SpawnAction             ; A823
    LDA ObjXLo,X                ; A826
    STA SpawnX                  ; A829
    LDA ObjYLo,X                ; A82C
    STA SpawnY                  ; A82F
    LDA #$00                    ; A832
    STA SpawnXHi                ; A834
    STA SpawnYHi                ; A837
    LDA #$00                    ; A83A
    STA SpawnAnimSet            ; A83C
    LDA #$00                    ; A83F
    STA SpawnAngle              ; A841
    LDA #$00                    ; A844
    STA SpawnFlags              ; A846
    LDA #$FF                    ; A849
    STA SpawnHealth             ; A84B
    LDA #$00                    ; A84E
    STA SpawnDamage             ; A850
    LDA #$0A                    ; A853
    STA SpawnProBank            ; A855
    LDA #$0E                    ; A858
    STA SpawnFrameBank          ; A85A
    LDA #$00                    ; A85D
    STA SpawnByte15             ; A85F
    LDA #$82                    ; A862
    STA $04                     ; A864
    LDA #$0F                    ; A866
    STA $05                     ; A868
    JSR SpawnObjectSlots20to23  ; A86A
    RTS                         ; A86D
SetRisingVelocity:
; evidence: sets Y velocity $0A1C:$09FE = $FFA0 (sign $0A3A = $FF), the fields SetObjectSpeed loads first and MoveObjectY uses
    LDA #$FF                    ; A86E
    STA ObjSpeedYHi,X           ; A870
    LDA #$FF                    ; A873
    STA ObjSpeedYLo,X           ; A875
    LDA #$A0                    ; A878
    STA ObjSpeedYFrac,X         ; A87A
    RTS                         ; A87D
AddToRoundScore:
; evidence: jump table on round $058E adds $0590 to digit $0586/$0588/$058A and redraws with B1BD/B202/B247
    LDA TryNumber               ; A87E
    AND #$03                    ; A881
    JSR JumpTableA              ; A883
    .word AddToRound1Score      ; A886
    .word AddToRound2Score      ; A888
    .word AddToRound3Score      ; A88A
; data region $32A88C-$32A88C (unused): RTS after AddToRoundScore's 3-word jump table: JumpTableA jumps through the table and never returns here (TryNumber is 0-2)
    .byte $60
AddToRound1Score:
; AddToRoundScore, round 0: digit $0586 + $0590 with carry into $0587, DrawRound1Score
    LDA Try1ScoreDigits         ; A88D
    CLC                         ; A890
    ADC PointsToAdd             ; A891
    CMP #$0A                    ; A894
    BCC B195_A89E               ; A896
    SEC                         ; A898
    SBC #$0A                    ; A899
    INC Try1ScoreDigits+1       ; A89B
B195_A89E:
    STA Try1ScoreDigits         ; A89E
    JSR DrawRound1Score         ; A8A1
    RTS                         ; A8A4
AddToRound2Score:
; round 1: digits $0588/$0589, DrawRound2Score
    LDA Try2ScoreDigits         ; A8A5
    CLC                         ; A8A8
    ADC PointsToAdd             ; A8A9
    CMP #$0A                    ; A8AC
    BCC B195_A8B6               ; A8AE
    SEC                         ; A8B0
    SBC #$0A                    ; A8B1
    INC Try2ScoreDigits+1       ; A8B3
B195_A8B6:
    STA Try2ScoreDigits         ; A8B6
    JSR DrawRound2Score         ; A8B9
    RTS                         ; A8BC
AddToRound3Score:
; round 2: digits $058A/$058B, DrawRound3Score
    LDA Try3ScoreDigits         ; A8BD
    CLC                         ; A8C0
    ADC PointsToAdd             ; A8C1
    CMP #$0A                    ; A8C4
    BCC B195_A8CE               ; A8C6
    SEC                         ; A8C8
    SBC #$0A                    ; A8C9
    INC Try3ScoreDigits+1       ; A8CB
B195_A8CE:
    STA Try3ScoreDigits         ; A8CE
    JSR DrawRound3Score         ; A8D1
    RTS                         ; A8D4
B195_A8D5:
    INC TryNumber               ; A8D5
    LDA #$43                    ; A8D8
    JSR SetStateMajor           ; A8DA
    RTS                         ; A8DD
FinishRound:
; evidence: if round $058E is 2 runs the result routines and sets state $42, else increments $058E and sets state $43
    LDA TryNumber               ; A8DE
    CMP #$02                    ; A8E1
    BNE B195_A8D5               ; A8E3
    JSR PackScoresAsBcd         ; A8E5
    JSR SelectBestRound         ; A8E8
    JSR SpawnType15Object       ; A8EB
    JSR SpawnRoundScoreDigits   ; A8EE
    LDA #$42                    ; A8F1
    JSR SetStateMajor           ; A8F3
    RTS                         ; A8F6
PackScoresAsBcd:
; $0591 = required score digits $0582/$0581, $0592-$0594 = round scores $0587/$0586, $0589/$0588, $058B/$058A as packed BCD bytes
    LDA QualifyDigits           ; A8F7
    STA QualifyBcd              ; A8FA
    LDA QualifyDigits+1         ; A8FD
    ASL A                       ; A900
    ASL A                       ; A901
    ASL A                       ; A902
    ASL A                       ; A903
    AND #$F0                    ; A904
    ORA QualifyBcd              ; A906
    STA QualifyBcd              ; A909
    LDA Try1ScoreDigits         ; A90C
    STA TryScoreBcd             ; A90F
    LDA Try1ScoreDigits+1       ; A912
    ASL A                       ; A915
    ASL A                       ; A916
    ASL A                       ; A917
    ASL A                       ; A918
    AND #$F0                    ; A919
    ORA TryScoreBcd             ; A91B
    STA TryScoreBcd             ; A91E
    LDA Try2ScoreDigits         ; A921
    STA TryScoreBcd+1           ; A924
    LDA Try2ScoreDigits+1       ; A927
    ASL A                       ; A92A
    ASL A                       ; A92B
    ASL A                       ; A92C
    ASL A                       ; A92D
    AND #$F0                    ; A92E
    ORA TryScoreBcd+1           ; A930
    STA TryScoreBcd+1           ; A933
    LDA Try3ScoreDigits         ; A936
    STA TryScoreBcd+2           ; A939
    LDA Try3ScoreDigits+1       ; A93C
    ASL A                       ; A93F
    ASL A                       ; A940
    ASL A                       ; A941
    ASL A                       ; A942
    AND #$F0                    ; A943
    ORA TryScoreBcd+2           ; A945
    STA TryScoreBcd+2           ; A948
    RTS                         ; A94B
SelectBestRound:
; round $058E = index (0-2) of the highest of the packed round scores $0592-$0594
    LDA TryScoreBcd+2           ; A94C
    CMP TryScoreBcd+1           ; A94F
    BCS B195_A962               ; A952
    LDA TryScoreBcd+1           ; A954
    CMP TryScoreBcd             ; A957
    BCS B195_A973               ; A95A
    LDA #$00                    ; A95C
    STA TryNumber               ; A95E
    RTS                         ; A961
B195_A962:
    CMP TryScoreBcd             ; A962
    BCS B195_A96D               ; A965
    LDA #$00                    ; A967
    STA TryNumber               ; A969
    RTS                         ; A96C
B195_A96D:
    LDA #$02                    ; A96D
    STA TryNumber               ; A96F
    RTS                         ; A972
B195_A973:
    LDA #$01                    ; A973
    STA TryNumber               ; A975
    RTS                         ; A978
CheckBestRoundPasses:
; JumpTableA on the best round $058E (SelectBestRound)
    LDA TryNumber               ; A979
    AND #$03                    ; A97C
    JSR JumpTableA              ; A97E
; data region $32A981-$32A982 (table): entry 0 (CheckRound1Passes) of the jump table after JSR JumpTableA at $A97E, indexed by TryNumber AND #$03, which SelectBestRound sets to 0-2
    .word CheckRound1Passes     ; A981
    .word CheckRound2Passes     ; A983
; data region $32A985-$32A986 (table): entry 2 (CheckRound3Passes) of the jump table after JSR JumpTableA at $A97E (TryNumber 0-2 from SelectBestRound)
    .word CheckRound3Passes     ; A985
; data region $32A987-$32A987 (unused): RTS after the 3-word jump table of CheckBestRoundPasses: JumpTableA never returns here
    .byte $60
B195_A988:
    JSR SpawnTypeFObject        ; A988
    LDA #$46                    ; A98B
    JSR SetStateMajor           ; A98D
    RTS                         ; A990
CheckRound1Passes:
; round 1 score $0592 >= required $0591: AddToTotalScore with its digits, StartNextLevel; else SpawnTypeFObject and state $46
    LDA TryScoreBcd             ; A991
    CMP QualifyBcd              ; A994
    BCC B195_A988               ; A997
    LDA Try1ScoreDigits+1       ; A999
    STA TryScoreBcd             ; A99C
    LDA Try1ScoreDigits         ; A99F
    STA QualifyBcd              ; A9A2
    JSR AddToTotalScore         ; A9A5
    JSR StartNextLevel          ; A9A8
    RTS                         ; A9AB
B195_A9AC:
    JSR SpawnTypeFObject        ; A9AC
    LDA #$46                    ; A9AF
    JSR SetStateMajor           ; A9B1
    RTS                         ; A9B4
CheckRound2Passes:
; the same with round 2 ($0593, digits $0588/$0589)
    LDA TryScoreBcd+1           ; A9B5
    CMP QualifyBcd              ; A9B8
    BCC B195_A9AC               ; A9BB
    LDA Try2ScoreDigits+1       ; A9BD
    STA TryScoreBcd             ; A9C0
    LDA Try2ScoreDigits         ; A9C3
    STA QualifyBcd              ; A9C6
    JSR AddToTotalScore         ; A9C9
    JSR StartNextLevel          ; A9CC
    RTS                         ; A9CF
B195_A9D0:
    JSR SpawnTypeFObject        ; A9D0
    LDA #$46                    ; A9D3
    JSR SetStateMajor           ; A9D5
    RTS                         ; A9D8
CheckRound3Passes:
; the same with round 3 ($0594, digits $058A/$058B)
    LDA TryScoreBcd+2           ; A9D9
    CMP QualifyBcd              ; A9DC
    BCC B195_A9D0               ; A9DF
    LDA Try3ScoreDigits+1       ; A9E1
    STA TryScoreBcd             ; A9E4
    LDA Try3ScoreDigits         ; A9E7
    STA QualifyBcd              ; A9EA
    JSR AddToTotalScore         ; A9ED
    JSR StartNextLevel          ; A9F0
    RTS                         ; A9F3
AddToTotalScore:
; evidence: adds $0591/$0592 to digits $0583/$0584 with decimal carry
    LDA TotalScoreDigits        ; A9F4
    CLC                         ; A9F7
    ADC QualifyBcd              ; A9F8
    CMP #$0A                    ; A9FB
    BCS B195_AA11               ; A9FD
    STA TotalScoreDigits        ; A9FF
    LDA TotalScoreDigits+1      ; AA02
    CLC                         ; AA05
    ADC TryScoreBcd             ; AA06
    CMP #$0A                    ; AA09
    BCS B195_AA29               ; AA0B
    STA TotalScoreDigits+1      ; AA0D
    RTS                         ; AA10
B195_AA11:
    SEC                         ; AA11
    SBC #$0A                    ; AA12
    STA TotalScoreDigits        ; AA14
    LDA TotalScoreDigits+1      ; AA17
    CLC                         ; AA1A
    ADC TryScoreBcd             ; AA1B
    CLC                         ; AA1E
    ADC #$01                    ; AA1F
    CMP #$0A                    ; AA21
    BCS B195_AA29               ; AA23
    STA TotalScoreDigits+1      ; AA25
    RTS                         ; AA28
B195_AA29:
    SEC                         ; AA29
    SBC #$0A                    ; AA2A
    STA TotalScoreDigits+1      ; AA2C
    INC TotalScoreDigits+2      ; AA2F
    LDA TotalScoreDigits+2      ; AA32
    CMP #$0A                    ; AA35
    BCS B195_AA3A               ; AA37
    RTS                         ; AA39
B195_AA3A:
    LDA #$00                    ; AA3A
    STA TotalScoreDigits+2      ; AA3C
    RTS                         ; AA3F
StartNextLevel:
; evidence: spawns B442 object, increments level $058F, clears round scores $0586-$058B, $058E, $0595/$0596, state $45
    JSR SpawnType14Object       ; AA40
    INC LevelNumber             ; AA43
    LDA #$00                    ; AA46
    STA Try1ScoreDigits         ; AA48
    STA Try1ScoreDigits+1       ; AA4B
    STA Try2ScoreDigits         ; AA4E
    STA Try2ScoreDigits+1       ; AA51
    STA Try3ScoreDigits         ; AA54
    STA Try3ScoreDigits+1       ; AA57
    STA TryNumber               ; AA5A
    STA Band64Flag              ; AA5D
    STA Band96Flag              ; AA60
    LDA #$45                    ; AA63
    JSR SetStateMajor           ; AA65
    RTS                         ; AA68
B195_AA69:
    RTS                         ; AA69
CheckObjectInBand64:
; evidence: if object X position $08D2 is $64-$69 stores its Y $0878 in $0597 and sets flag $0595
    LDA ObjXLo,X                ; AA6A
    CMP #$64                    ; AA6D
    BCC B195_AA69               ; AA6F
    CMP #$6A                    ; AA71
    BCS B195_AA69               ; AA73
    LDA ObjYLo,X                ; AA75
    STA Band64Y                 ; AA78
    LDA #$01                    ; AA7B
    STA Band64Flag              ; AA7D
    RTS                         ; AA80
B195_AA81:
    RTS                         ; AA81
CheckObjectInBand96:
; evidence: if object X position $08D2 is $96-$9B stores its Y $0878 in $0598 and sets flag $0596
    LDA ObjXLo,X                ; AA82
    CMP #$96                    ; AA85
    BCC B195_AA81               ; AA87
    CMP #$9C                    ; AA89
    BCS B195_AA81               ; AA8B
    LDA ObjYLo,X                ; AA8D
    STA Band96Y                 ; AA90
    LDA #$01                    ; AA93
    STA Band96Flag              ; AA95
    RTS                         ; AA98
B195_AA99:
    RTS                         ; AA99
PlaceObjectAtBand64Mark:
; if flag $0595 (CheckObjectInBand64): object X to X $68, Y $0597, flag cleared
    LDA Band64Flag              ; AA9A
    BEQ B195_AA99               ; AA9D
    LDA #$68                    ; AA9F
    STA ObjXLo,X                ; AAA1
    LDA Band64Y                 ; AAA4
    STA ObjYLo,X                ; AAA7
    LDA #$00                    ; AAAA
    STA Band64Flag              ; AAAC
    RTS                         ; AAAF
B195_AAB0:
    RTS                         ; AAB0
PlaceObjectAtBand96Mark:
; if flag $0596 (CheckObjectInBand96): object X to X $98, Y $0598, flag cleared
    LDA Band96Flag              ; AAB1
    BEQ B195_AAB0               ; AAB4
    LDA #$98                    ; AAB6
    STA ObjXLo,X                ; AAB8
    LDA Band96Y                 ; AABB
    STA ObjYLo,X                ; AABE
    LDA #$00                    ; AAC1
    STA Band96Flag              ; AAC3
    RTS                         ; AAC6
SpawnRoundScoreDigits:
; evidence: jump table on round $058E to AAD9/AB10/AB47, each spawns four digit objects via B331
    LDA $8000                   ; AAC7
    LDA TryNumber               ; AACA
    AND #$03                    ; AACD
    JSR JumpTableA              ; AACF
; data region $32AAD2-$32AAD3 (table): entry 0 (SpawnRound1ScoreDigits) of the jump table after JSR JumpTableA at $AACF, indexed by TryNumber AND #$03 (0-2; SelectBestRound picks it before SpawnRoundScoreDigits)
    .word SpawnRound1ScoreDigits; AAD2
    .word SpawnRound2ScoreDigits; AAD4
; data region $32AAD6-$32AAD7 (table): entry 2 (SpawnRound3ScoreDigits) of the jump table after JSR JumpTableA at $AACF (TryNumber 0-2)
    .word SpawnRound3ScoreDigits; AAD6
; data region $32AAD8-$32AAD8 (unused): RTS after SpawnRoundScoreDigits' 3-word jump table: JumpTableA never returns here
    .byte $60
SpawnRound1ScoreDigits:
; SpawnRoundScoreDigits for round 0: digits $0587, $0586, 0, 0 at X $74/$7C/$84/$8C (SpawnDigitObject)
    LDA Try1ScoreDigits+1       ; AAD9
    STA DigitValue              ; AADC
    LDA #$74                    ; AADF
    STA DigitX                  ; AAE1
    JSR SpawnDigitObject        ; AAE4
    LDA Try1ScoreDigits         ; AAE7
    STA DigitValue              ; AAEA
    LDA #$7C                    ; AAED
    STA DigitX                  ; AAEF
    JSR SpawnDigitObject        ; AAF2
    LDA #$00                    ; AAF5
    STA DigitValue              ; AAF7
    LDA #$84                    ; AAFA
    STA DigitX                  ; AAFC
    JSR SpawnDigitObject        ; AAFF
    LDA #$00                    ; AB02
    STA DigitValue              ; AB04
    LDA #$8C                    ; AB07
    STA DigitX                  ; AB09
    JSR SpawnDigitObject        ; AB0C
    RTS                         ; AB0F
SpawnRound2ScoreDigits:
; round 1: digits $0589, $0588, 0, 0
    LDA Try2ScoreDigits+1       ; AB10
    STA DigitValue              ; AB13
    LDA #$74                    ; AB16
    STA DigitX                  ; AB18
    JSR SpawnDigitObject        ; AB1B
    LDA Try2ScoreDigits         ; AB1E
    STA DigitValue              ; AB21
    LDA #$7C                    ; AB24
    STA DigitX                  ; AB26
    JSR SpawnDigitObject        ; AB29
    LDA #$00                    ; AB2C
    STA DigitValue              ; AB2E
    LDA #$84                    ; AB31
    STA DigitX                  ; AB33
    JSR SpawnDigitObject        ; AB36
    LDA #$00                    ; AB39
    STA DigitValue              ; AB3B
    LDA #$8C                    ; AB3E
    STA DigitX                  ; AB40
    JSR SpawnDigitObject        ; AB43
    RTS                         ; AB46
SpawnRound3ScoreDigits:
; round 2: digits $058B, $058A, 0, 0
    LDA Try3ScoreDigits+1       ; AB47
    STA DigitValue              ; AB4A
    LDA #$74                    ; AB4D
    STA DigitX                  ; AB4F
    JSR SpawnDigitObject        ; AB52
    LDA Try3ScoreDigits         ; AB55
    STA DigitValue              ; AB58
    LDA #$7C                    ; AB5B
    STA DigitX                  ; AB5D
    JSR SpawnDigitObject        ; AB60
    LDA #$00                    ; AB63
    STA DigitValue              ; AB65
    LDA #$84                    ; AB68
    STA DigitX                  ; AB6A
    JSR SpawnDigitObject        ; AB6D
    LDA #$00                    ; AB70
    STA DigitValue              ; AB72
    LDA #$8C                    ; AB75
    STA DigitX                  ; AB77
    JSR SpawnDigitObject        ; AB7A
    RTS                         ; AB7D
DrawGameEndBlock:
; 12 x 2 block from screen offset $0980 at nametable $0394 (QueueScreenBlockX2, then its attributes with QueueScreenBlockX2_2) and waits for the NMI; after the last level, before state $47
; data region $32AB7E-$32ABBD (code): routine called by JSR $AB7E at $A555 in type $14's handler when the last level (LevelNumber 9) is passed: two 12 x 2 screen blocks from $0980 to PPU $0394 (JSR $D729 and $D7BC), clears bit 7 of $3E, JSR $E82B, RTS
    LDA #$80                    ; AB7E
    STA $04                     ; AB80
    LDA #$09                    ; AB82
    STA $05                     ; AB84
    LDA #$94                    ; AB86
    STA $02                     ; AB88
    LDA #$03                    ; AB8A
    STA $03                     ; AB8C
    LDA #$0C                    ; AB8E
    STA $06                     ; AB90
    LDA #$02                    ; AB92
    STA $07                     ; AB94
    JSR QueueScreenBlockX2      ; AB96
    LDA #$80                    ; AB99
    STA $04                     ; AB9B
    LDA #$09                    ; AB9D
    STA $05                     ; AB9F
    LDA #$94                    ; ABA1
    STA $02                     ; ABA3
    LDA #$03                    ; ABA5
    STA $03                     ; ABA7
    LDA #$0C                    ; ABA9
    STA $06                     ; ABAB
    LDA #$02                    ; ABAD
    STA $07                     ; ABAF
    JSR QueueScreenBlockX2_2    ; ABB1
    LDA NMIFlag                 ; ABB4
    AND #$7F                    ; ABB6
    STA NMIFlag                 ; ABB8
    JSR WaitNMI                 ; ABBA
    RTS                         ; ABBD
B195_ABBE:
    LDA StateMajor              ; ABBE
    AND #$0F                    ; ABC0
    JSR JumpTableA              ; ABC2
    .word State40               ; ABC5
    .word State41               ; ABC7
    .word State42               ; ABC9
    .word State43               ; ABCB
    .word State44               ; ABCD
    .word State45               ; ABCF
    .word State46               ; ABD1
; data region $32ABD3-$32ABD4 (table): entry 7 (State47) of the state jump table read with StateMajor AND #$0F (State40-State47): state $47 is set at $A55A after the last level
    .word State47               ; ABD3
State40:
    JSR InitGameVars            ; ABD5
    LDA #$41                    ; ABD8
    JSR SetStateMajor           ; ABDA
    RTS                         ; ABDD
State41:
    LDA #$00                    ; ABDE
    STA SndRequest              ; ABE0
    JSR ClearObjectsAndSprites  ; ABE3
    LDA #$88                    ; ABE6
    STA PPUCTRL_Shadow          ; ABE8
    LDA PPUMASK_Shadow          ; ABEA
    ORA #$1E                    ; ABEC
    STA PPUMASK_Shadow          ; ABEE
    LDA #$40                    ; ABF0
    STA Reg2010_Shadow          ; ABF2
    LDA #$00                    ; ABF4
    STA CameraY                 ; ABF6
    STA CameraY+1               ; ABF8
    STA CameraX                 ; ABFA
    STA CameraX+1               ; ABFC
    LDA #$00                    ; ABFE
    STA StageStartNametable     ; AC00
    LDA #$02                    ; AC02
    STA StageStartScrollY       ; AC04
    LDA #$00                    ; AC06
    STA StageStartScrollX       ; AC08
    LDA #$00                    ; AC0A
    STA StageNumber             ; AC0C
    JSR LoadStage               ; AC0E
    JSR DrawZeroDigits          ; AC11
    JSR SpawnType13Object       ; AC14
    LDA #$98                    ; AC17
    STA TryScoreBcd+1           ; AC19
    LDA #$62                    ; AC1C
    STA TryScoreBcd+2           ; AC1E
    LDA LevelNumber             ; AC21
    CLC                         ; AC24
    ADC #$01                    ; AC25
    STA DigitValue              ; AC27
    JSR SpawnDigitObjectAlt     ; AC2A
    JSR SpawnType11Object       ; AC2D
    JSR LoadLevelTimer          ; AC30
    JSR DrawRequiredScore       ; AC33
    JSR DrawTotalScore          ; AC36
    LDA #$42                    ; AC39
    JSR SetStateMajor           ; AC3B
    RTS                         ; AC3E
State42:
    RTS                         ; AC3F
State43:
    LDA #$00                    ; AC40
    STA SightAction             ; AC42
    JSR LoadLevelTimer          ; AC45
    JSR SpawnTypeCInSlot26      ; AC48
    JSR SpawnType7InSlot24      ; AC4B
    JSR SpawnType8InSlot25      ; AC4E
    JSR SpawnType0InSlot0       ; AC51
    JSR DrawRequiredScore       ; AC54
    JSR DrawTotalScore          ; AC57
    JSR DrawRoundScores         ; AC5A
    LDA #$01                    ; AC5D
    STA SpawnTimer              ; AC5F
    LDA #$01                    ; AC62
    STA SightAction             ; AC64
    LDA #$44                    ; AC67
    JSR SetStateMajor           ; AC69
    RTS                         ; AC6C
State44:
    JSR AdvanceSpawnTimer       ; AC6D
    JSR CountDownClock          ; AC70
    JSR TrySpawnRandomObject    ; AC73
    JSR CheckTimeUp             ; AC76
    JSR DrawClockSprites        ; AC79
    JSR HandlePause             ; AC7C
    RTS                         ; AC7F
State45:
    RTS                         ; AC80
State46:
    RTS                         ; AC81
State47:
    LDA PadPressed              ; AC82
    AND #$10                    ; AC84
    BNE B195_AC89               ; AC86
    RTS                         ; AC88
B195_AC89:
    JMP ReturnToMenu            ; AC89
SpawnType0InSlot0:
; evidence: spawn template type 0 at X $84, Y $B0 with SpawnObjectSlot0
    LDA #$00                    ; AC8C
    STA SpawnType               ; AC8E
    LDA #$0A                    ; AC91
    STA SpawnSpriteAttr         ; AC93
    LDA #$00                    ; AC96
    STA SpawnHitClass           ; AC98
    LDA #$00                    ; AC9B
    STA SpawnAction             ; AC9D
    LDA #$84                    ; ACA0
    STA SpawnX                  ; ACA2
    LDA #$B0                    ; ACA5
    STA SpawnY                  ; ACA7
    LDA #$00                    ; ACAA
    STA SpawnXHi                ; ACAC
    STA SpawnYHi                ; ACAF
    LDA #$00                    ; ACB2
    STA SpawnAnimSet            ; ACB4
    LDA #$00                    ; ACB7
    STA SpawnAngle              ; ACB9
    LDA #$00                    ; ACBC
    STA SpawnFlags              ; ACBE
    LDA #$FF                    ; ACC1
    STA SpawnHealth             ; ACC3
    LDA #$00                    ; ACC6
    STA SpawnDamage             ; ACC8
    LDA #$0A                    ; ACCB
    STA SpawnProBank            ; ACCD
    LDA #$0E                    ; ACD0
    STA SpawnFrameBank          ; ACD2
    LDA #$00                    ; ACD5
    STA SpawnByte15             ; ACD7
    LDA #$82                    ; ACDA
    STA $04                     ; ACDC
    LDA #$0F                    ; ACDE
    STA $05                     ; ACE0
    JSR SpawnObjectSlot0        ; ACE2
    RTS                         ; ACE5
SpawnType1InSlot0:
; spawn template type 1 at X $80, Y $B0 with SpawnObjectSlot0
    LDA #$01                    ; ACE6
    STA SpawnType               ; ACE8
    LDA #$0A                    ; ACEB
    STA SpawnSpriteAttr         ; ACED
    LDA #$00                    ; ACF0
    STA SpawnHitClass           ; ACF2
    LDA #$00                    ; ACF5
    STA SpawnAction             ; ACF7
    LDA #$80                    ; ACFA
    STA SpawnX                  ; ACFC
    LDA #$B0                    ; ACFF
    STA SpawnY                  ; AD01
    LDA #$00                    ; AD04
    STA SpawnXHi                ; AD06
    STA SpawnYHi                ; AD09
    LDA #$00                    ; AD0C
    STA SpawnAnimSet            ; AD0E
    LDA #$00                    ; AD11
    STA SpawnAngle              ; AD13
    LDA #$00                    ; AD16
    STA SpawnFlags              ; AD18
    LDA #$FF                    ; AD1B
    STA SpawnHealth             ; AD1D
    LDA #$00                    ; AD20
    STA SpawnDamage             ; AD22
    LDA #$0A                    ; AD25
    STA SpawnProBank            ; AD27
    LDA #$0E                    ; AD2A
    STA SpawnFrameBank          ; AD2C
    LDA #$00                    ; AD2F
    STA SpawnByte15             ; AD31
    LDA #$82                    ; AD34
    STA $04                     ; AD36
    LDA #$0F                    ; AD38
    STA $05                     ; AD3A
    JSR SpawnObjectSlot0        ; AD3C
    RTS                         ; AD3F
SpawnType2InSlot0:
; spawn template type 2 at X $84, Y $B0 with SpawnObjectSlot0
    LDA #$02                    ; AD40
    STA SpawnType               ; AD42
    LDA #$0A                    ; AD45
    STA SpawnSpriteAttr         ; AD47
    LDA #$00                    ; AD4A
    STA SpawnHitClass           ; AD4C
    LDA #$00                    ; AD4F
    STA SpawnAction             ; AD51
    LDA #$84                    ; AD54
    STA SpawnX                  ; AD56
    LDA #$B0                    ; AD59
    STA SpawnY                  ; AD5B
    LDA #$00                    ; AD5E
    STA SpawnXHi                ; AD60
    STA SpawnYHi                ; AD63
    LDA #$00                    ; AD66
    STA SpawnAnimSet            ; AD68
    LDA #$00                    ; AD6B
    STA SpawnAngle              ; AD6D
    LDA #$00                    ; AD70
    STA SpawnFlags              ; AD72
    LDA #$FF                    ; AD75
    STA SpawnHealth             ; AD77
    LDA #$00                    ; AD7A
    STA SpawnDamage             ; AD7C
    LDA #$0A                    ; AD7F
    STA SpawnProBank            ; AD81
    LDA #$0E                    ; AD84
    STA SpawnFrameBank          ; AD86
    LDA #$00                    ; AD89
    STA SpawnByte15             ; AD8B
    LDA #$82                    ; AD8E
    STA $04                     ; AD90
    LDA #$0F                    ; AD92
    STA $05                     ; AD94
    JSR SpawnObjectSlot0        ; AD96
    RTS                         ; AD99
SpawnType13InSlot0:
; evidence: spawn template type $0D at X $84, Y $B0 with SpawnObjectSlot0
    LDA #$0D                    ; AD9A
    STA SpawnType               ; AD9C
    LDA #$0A                    ; AD9F
    STA SpawnSpriteAttr         ; ADA1
    LDA #$00                    ; ADA4
    STA SpawnHitClass           ; ADA6
    LDA #$00                    ; ADA9
    STA SpawnAction             ; ADAB
    LDA #$84                    ; ADAE
    STA SpawnX                  ; ADB0
    LDA #$B0                    ; ADB3
    STA SpawnY                  ; ADB5
    LDA #$00                    ; ADB8
    STA SpawnXHi                ; ADBA
    STA SpawnYHi                ; ADBD
    LDA #$00                    ; ADC0
    STA SpawnAnimSet            ; ADC2
    LDA #$00                    ; ADC5
    STA SpawnAngle              ; ADC7
    LDA #$00                    ; ADCA
    STA SpawnFlags              ; ADCC
    LDA #$FF                    ; ADCF
    STA SpawnHealth             ; ADD1
    LDA #$00                    ; ADD4
    STA SpawnDamage             ; ADD6
    LDA #$0A                    ; ADD9
    STA SpawnProBank            ; ADDB
    LDA #$0E                    ; ADDE
    STA SpawnFrameBank          ; ADE0
    LDA #$00                    ; ADE3
    STA SpawnByte15             ; ADE5
    LDA #$82                    ; ADE8
    STA $04                     ; ADEA
    LDA #$0F                    ; ADEC
    STA $05                     ; ADEE
    JSR SpawnObjectSlot0        ; ADF0
    RTS                         ; ADF3
B195_ADF4:
; data region $32ADF4-$32ADF4 (table): bank 195 $ADF4: low byte of entry 0 (tile word $0014, digit 0) of the 10-word digit tile table $ADF4, read by LDA $ADF4,Y in the score and required-score drawers ($B10C, $B12E ... $B26E) with Y = digit * 2, just before LDA $ADF5,Y with the same Y; the high byte $ADF5 is marked read by the recordings and is not a discarded-read address, so Y = 0 (a digit 0) occurred there; $ADF4 itself is also the discarded read after the RTS at $ADF3, so its own flag is not the evidence
    .byte $14
B195_ADF5:
    .byte $00,$16,$00,$18,$00,$1A,$00,$52,$00
; data region $32ADFE-$32AE07 (table): entries 5-9 of the 10-word digit tile table $ADF4, read by the score and required-score drawers ($B10C, $B12E, ... $B26E: LDA $ADF4,Y / $ADF5,Y with Y = digit * 2)
    .byte $54,$00,$56,$00,$58,$00,$5A,$00,$36,$00
CountDownClock:
; clock digits $057D (lowest) to $0580 - 1 with decimal borrow, stopping at 0000 (State44, every frame)
    LDA ClockDigits             ; AE08
    CMP #$00                    ; AE0B
    BEQ B195_AE13               ; AE0D
    DEC ClockDigits             ; AE0F
    RTS                         ; AE12
B195_AE13:
    LDA #$09                    ; AE13
    STA ClockDigits             ; AE15
    LDA ClockDigits+1           ; AE18
    CMP #$00                    ; AE1B
    BEQ B195_AE23               ; AE1D
    DEC ClockDigits+1           ; AE1F
    RTS                         ; AE22
B195_AE23:
    LDA #$09                    ; AE23
    STA ClockDigits+1           ; AE25
    LDA ClockDigits+2           ; AE28
    CMP #$00                    ; AE2B
    BEQ B195_AE33               ; AE2D
    DEC ClockDigits+2           ; AE2F
    RTS                         ; AE32
B195_AE33:
    LDA #$09                    ; AE33
    STA ClockDigits+2           ; AE35
    LDA ClockDigits+3           ; AE38
    CMP #$00                    ; AE3B
    BEQ B195_AE43               ; AE3D
    DEC ClockDigits+3           ; AE3F
    RTS                         ; AE42
B195_AE43:
    RTS                         ; AE43
AdvanceSpawnTimer:
; $0573 += 1, back to 1 after $F0
    LDA SpawnTimer              ; AE44
    CMP #$F0                    ; AE47
    BEQ B195_AE4F               ; AE49
    INC SpawnTimer              ; AE4B
    RTS                         ; AE4E
B195_AE4F:
    LDA #$01                    ; AE4F
    STA SpawnTimer              ; AE51
    RTS                         ; AE54
DivideByteVars:
; evidence: Divide32by16 of $0574 by $0575; results to $0576 and $0577
    LDA DivDividend             ; AE55
    STA $00                     ; AE58
    LDA #$00                    ; AE5A
    STA $01                     ; AE5C
    STA $02                     ; AE5E
    STA $03                     ; AE60
    LDA DivDivisor              ; AE62
    STA $04                     ; AE65
    LDA #$00                    ; AE67
    STA $05                     ; AE69
    JSR Divide32by16            ; AE6B
    LDA $06                     ; AE6E
    STA DivRemainder            ; AE70
    LDA $00                     ; AE73
    STA DivQuotient             ; AE75
    RTS                         ; AE78
GetSpawnTimerMod40:
; DivideByteVars of $0573 by $28: remainder in $0576, quotient in $0577 (and $00)
    LDA SpawnTimer              ; AE79
    STA DivDividend             ; AE7C
    LDA #$28                    ; AE7F
    STA DivDivisor              ; AE81
    JSR DivideByteVars          ; AE84
    RTS                         ; AE87
B195_AE88:
    RTS                         ; AE88
TrySpawnRandomObject:
; when the remainder of $0573 / 40 equals the quotient ($00): random start $0578 (0-6, position table $B05F) and random type (tables $B04F/$B057), SpawnObjectSlots1to19
    JSR GetSpawnTimerMod40      ; AE89
    LDA DivRemainder            ; AE8C
    CMP $00                     ; AE8F
    BNE B195_AE88               ; AE91
    JSR RandomNext              ; AE93
    LDA RandomSeed              ; AE96
    STA DivDividend             ; AE98
    LDA #$07                    ; AE9B
    STA DivDivisor              ; AE9D
    JSR DivideByteVars          ; AEA0
    LDA DivRemainder            ; AEA3
    STA SpawnStartIndex         ; AEA6
    JSR RandomNext              ; AEA9
    LDA RandomSeed              ; AEAC
    STA DivDividend             ; AEAE
    LDA #$07                    ; AEB1
    STA DivDivisor              ; AEB3
    JSR DivideByteVars          ; AEB6
    LDA DivRemainder            ; AEB9
    TAY                         ; AEBC
    LDA B195_B04F,Y             ; AEBD
    STA SpawnType               ; AEC0
    LDA B195_B057,Y             ; AEC3
    STA SpawnHitClass           ; AEC6
    LDA #$2A                    ; AEC9
    STA SpawnSpriteAttr         ; AECB
    LDA #$00                    ; AECE
    STA SpawnAction             ; AED0
    LDA SpawnStartIndex         ; AED3
    ASL A                       ; AED6
    TAY                         ; AED7
    LDA B195_B05F,Y             ; AED8
    STA $00                     ; AEDB
    LDA B195_B05F+1,Y           ; AEDD
    STA $01                     ; AEE0
    LDY #$00                    ; AEE2
    LDA ($00),Y                 ; AEE4
    STA SpawnX                  ; AEE6
    INY                         ; AEE9
    LDA ($00),Y                 ; AEEA
    STA SpawnY                  ; AEEC
    LDA #$00                    ; AEEF
    STA SpawnXHi                ; AEF1
    STA SpawnYHi                ; AEF4
    LDA #$00                    ; AEF7
    STA SpawnAnimSet            ; AEF9
    LDA #$00                    ; AEFC
    STA SpawnAngle              ; AEFE
    LDA #$00                    ; AF01
    STA SpawnFlags              ; AF03
    LDA #$FF                    ; AF06
    STA SpawnHealth             ; AF08
    LDA #$00                    ; AF0B
    STA SpawnDamage             ; AF0D
    LDA #$0A                    ; AF10
    STA SpawnProBank            ; AF12
    LDA #$0E                    ; AF15
    STA SpawnFrameBank          ; AF17
    LDA SpawnStartIndex         ; AF1A
    STA SpawnByte15             ; AF1D
    LDA #$82                    ; AF20
    STA $04                     ; AF22
    LDA #$0F                    ; AF24
    STA $05                     ; AF26
    JSR SpawnObjectSlots1to19   ; AF28
    RTS                         ; AF2B
B195_AF2C:
; data region $32AF2C-$32AF2C (table): bank 195 $AF2C: X byte ($E8) of entry 0 of the 3-entry X/Y table $AF2C, read by LDA $AF2C,Y at $AF4B (to SpawnX) with Y = TryNumber * 2 (ASL A, TAY at $AF49), just before LDA $AF2D,Y at $AF51 (to SpawnY) with the same Y; the Y byte $AF2D of entry 0 is marked read by the recordings and is not a discarded-read address, so Y = 0 occurred there; $AF2C itself is also the discarded read after the RTS at $AF2B, so its own flag is not the evidence
    .byte $E8
B195_AF2D:
    .byte $D2,$E8,$DA,$E8,$E4
SpawnTypeCInSlot26:
; spawn template type $0C at the position for round $058E (table $AF2C), SpawnObjectSlot26
    LDA #$0C                    ; AF32
    STA SpawnType               ; AF34
    LDA #$2A                    ; AF37
    STA SpawnSpriteAttr         ; AF39
    LDA #$00                    ; AF3C
    STA SpawnHitClass           ; AF3E
    LDA #$00                    ; AF41
    STA SpawnAction             ; AF43
    LDA TryNumber               ; AF46
    ASL A                       ; AF49
    TAY                         ; AF4A
    LDA B195_AF2C,Y             ; AF4B
    STA SpawnX                  ; AF4E
    LDA B195_AF2D,Y             ; AF51
    STA SpawnY                  ; AF54
    LDA #$00                    ; AF57
    STA SpawnXHi                ; AF59
    STA SpawnYHi                ; AF5C
    LDA #$00                    ; AF5F
    STA SpawnAnimSet            ; AF61
    LDA #$00                    ; AF64
    STA SpawnAngle              ; AF66
    LDA #$00                    ; AF69
    STA SpawnFlags              ; AF6B
    LDA #$FF                    ; AF6E
    STA SpawnHealth             ; AF70
    LDA #$00                    ; AF73
    STA SpawnDamage             ; AF75
    LDA #$0A                    ; AF78
    STA SpawnProBank            ; AF7A
    LDA #$0E                    ; AF7D
    STA SpawnFrameBank          ; AF7F
    LDA #$00                    ; AF82
    STA SpawnByte15             ; AF84
    LDA #$82                    ; AF87
    STA $04                     ; AF89
    LDA #$0F                    ; AF8B
    STA $05                     ; AF8D
    JSR SpawnObjectSlot26       ; AF8F
    RTS                         ; AF92
SpawnPauseObject:
; called by HandlePause ($ED1A) when Start pauses: record $0F82 type $0E at object 0's position ($0878/$0896, $08D2/$08F0), SpawnObjectSlots1to19
    LDY #$00                    ; AF93
    LDA #$0E                    ; AF95
    STA SpawnType               ; AF97
    LDA #$00                    ; AF9A
    STA SpawnAction             ; AF9C
    LDA #$00                    ; AF9F
    STA SpawnAnimSet            ; AFA1
    LDA #$00                    ; AFA4
    STA SpawnAngle              ; AFA6
    LDA ObjYLo,Y                ; AFA9
    STA SpawnY                  ; AFAC
    LDA ObjYHi,Y                ; AFAF
    STA SpawnYHi                ; AFB2
    LDA ObjXLo,Y                ; AFB5
    STA SpawnX                  ; AFB8
    LDA ObjXHi,Y                ; AFBB
    STA SpawnXHi                ; AFBE
    LDA #$00                    ; AFC1
    STA SpawnHitClass           ; AFC3
    LDA #$00                    ; AFC6
    STA SpawnFlags              ; AFC8
    LDA #$FF                    ; AFCB
    STA SpawnHealth             ; AFCD
    LDA #$00                    ; AFD0
    STA SpawnDamage             ; AFD2
    LDA #$6A                    ; AFD5
    STA SpawnSpriteAttr         ; AFD7
    LDA #$0A                    ; AFDA
    STA SpawnProBank            ; AFDC
    LDA #$0E                    ; AFDF
    STA SpawnFrameBank          ; AFE1
    LDA #$00                    ; AFE4
    STA SpawnByte15             ; AFE6
    LDA #$82                    ; AFE9
    STA $04                     ; AFEB
    LDA #$0F                    ; AFED
    STA $05                     ; AFEF
    JSR SpawnObjectSlots1to19   ; AFF1
    RTS                         ; AFF4
SpawnTypeFObject:
; evidence: spawn template type $0F at X $60, Y $80 in slots 1-19
    LDA #$0F                    ; AFF5
    STA SpawnType               ; AFF7
    LDA #$4A                    ; AFFA
    STA SpawnSpriteAttr         ; AFFC
    LDA #$00                    ; AFFF
    STA SpawnHitClass           ; B001
    LDA #$00                    ; B004
    STA SpawnAction             ; B006
    LDA #$60                    ; B009
    STA SpawnX                  ; B00B
    LDA #$80                    ; B00E
    STA SpawnY                  ; B010
    LDA #$00                    ; B013
    STA SpawnXHi                ; B015
    STA SpawnYHi                ; B018
    LDA #$00                    ; B01B
    STA SpawnAnimSet            ; B01D
    LDA #$00                    ; B020
    STA SpawnAngle              ; B022
    LDA #$00                    ; B025
    STA SpawnFlags              ; B027
    LDA #$FF                    ; B02A
    STA SpawnHealth             ; B02C
    LDA #$00                    ; B02F
    STA SpawnDamage             ; B031
    LDA #$0A                    ; B034
    STA SpawnProBank            ; B036
    LDA #$0E                    ; B039
    STA SpawnFrameBank          ; B03B
    LDA #$00                    ; B03E
    STA SpawnByte15             ; B040
    LDA #$82                    ; B043
    STA $04                     ; B045
    LDA #$0F                    ; B047
    STA $05                     ; B049
    JSR SpawnObjectSlots1to19   ; B04B
    RTS                         ; B04E
B195_B04F:
; data region $32B04F-$32B04F (table): bank 195 $B04F: entry 0 of the 8-byte random object type table $B04F, read by LDA $B04F,Y at $AEBD in TrySpawnRandomObject (to SpawnType) with Y = RandomSeed mod 7 (DivideByteVars by 7 at $AEB6, remainder to Y), just before LDA $B057,Y at $AEC3 (hit class) with the same Y; entry 0 of $B057 is marked read by the recordings and is not a discarded-read address, so Y = 0 occurred there; $B04F itself is also the discarded read after the RTS at $B04E, so its own flag is not the evidence
    .byte $03,$03,$03,$04,$03,$03,$03
; data region $32B056-$32B056 (unused): entry 7 of the 8-byte random type table $B04F: TrySpawnRandomObject reads it with Y = RandomSeed mod 7 (DivideByteVars by 7 at $AEB6), so Y stays 0-6
    .byte $04
B195_B057:
    .byte $03,$03,$03,$04,$03,$03,$03
; data region $32B05E-$32B05E (unused): entry 7 of the 8-byte hit class table $B057, read by TrySpawnRandomObject with the same Y (0-6) as $B04F
    .byte $04
B195_B05F:
    .addr B195_B06F             ; B05F
    .addr B195_B082             ; B061
    .addr B195_B095             ; B063
    .addr B195_B0A8             ; B065
    .addr B195_B0BB             ; B067
    .addr B195_B0CE             ; B069
    .addr B195_B0E1             ; B06B
; data region $32B06D-$32B06E (unused): entry 7 (word $B0F4) of the 8-word start record table $B05F: SpawnStartIndex is RandomSeed mod 7 (0-6) and goes to ObjInitByte15, which LoadTypeMotionSet1/2 and LoadTypeFields8to10 use as the index; other spawns set 0
    .addr B195_B0F4             ; B06D
B195_B06F:
    .byte $E6,$90,$20,$FE,$FF,$80,$FD,$FF,$0A,$00,$00,$E6,$94,$20,$FE,$FF
    .byte $C0,$FF,$FF
B195_B082:
    .byte $E6,$94,$10,$FE,$FF,$60,$FD,$FF,$0C,$00,$00,$E6,$98,$10,$FE,$FF
    .byte $E0,$FF,$FF
B195_B095:
    .byte $E6,$98,$00,$FE,$FF,$40,$FD,$FF,$0E,$00,$00,$E6,$9C,$00,$FE,$FF
    .byte $C0,$FF,$FF
B195_B0A8:
    .byte $E6,$9C,$80,$FE,$FF,$A0,$FD,$FF,$0A,$00,$00,$E6,$A0,$80,$FE,$FF
    .byte $D0,$FF,$FF
B195_B0BB:
    .byte $1A,$90,$A0,$01,$00,$60,$FD,$FF,$0A,$00,$00,$1A,$94,$A0,$01,$00
    .byte $E0,$FF,$FF
B195_B0CE:
    .byte $1A,$94,$A0,$01,$00,$40,$FD,$FF,$0A,$00,$00,$1A,$98,$A0,$01,$00
    .byte $D0,$FF,$FF
B195_B0E1:
    .byte $1A,$98,$40,$01,$00,$20,$FD,$FF,$0C,$00,$00,$1A,$9C,$40,$01,$00
    .byte $D0,$FF,$FF
B195_B0F4:
; data region $32B0F4-$32B106 (unused): 19-byte start record (position, two speed sets, acceleration, like the seven records $B06F-$B0E1) pointed at only by the unused entry 7 of $B05F
    .byte $1A,$9C,$C0,$01,$00,$20,$FD,$FF,$0D,$00,$00,$1A,$A0,$C0,$01,$00
    .byte $F0,$FF,$FF
DrawRequiredScore:
; evidence: draws digits $0582/$0581 (the level's required score from LoadLevelTimer, compared with the best round by CheckRound1-3Passes; not counted down by CountDownClock) as 1x1 blocks at offsets $14/$16 via QueueScreenBlockX2 (round 3: was DrawTimerHighDigits)
    LDA QualifyDigits+1         ; B107
    ASL A                       ; B10A
    TAY                         ; B10B
    LDA B195_ADF4,Y             ; B10C
    STA $04                     ; B10F
    LDA B195_ADF5,Y             ; B111
    STA $05                     ; B114
    LDA #$14                    ; B116
    STA $02                     ; B118
    LDA #$00                    ; B11A
    STA $03                     ; B11C
    LDA #$01                    ; B11E
    STA $06                     ; B120
    LDA #$01                    ; B122
    STA $07                     ; B124
    JSR QueueScreenBlockX2      ; B126
    LDA QualifyDigits           ; B129
    ASL A                       ; B12C
    TAY                         ; B12D
    LDA B195_ADF4,Y             ; B12E
    STA $04                     ; B131
    LDA B195_ADF5,Y             ; B133
    STA $05                     ; B136
    LDA #$16                    ; B138
    STA $02                     ; B13A
    LDA #$00                    ; B13C
    STA $03                     ; B13E
    LDA #$01                    ; B140
    STA $06                     ; B142
    LDA #$01                    ; B144
    STA $07                     ; B146
    JSR QueueScreenBlockX2      ; B148
    RTS                         ; B14B
DrawTotalScore:
; evidence: draws digits $0585/$0584/$0583 at offsets $52/$54/$56 via QueueScreenBlockX2
    LDA TotalScoreDigits+2      ; B14C
    ASL A                       ; B14F
    TAY                         ; B150
    LDA B195_ADF4,Y             ; B151
    STA $04                     ; B154
    LDA B195_ADF5,Y             ; B156
    STA $05                     ; B159
    LDA #$52                    ; B15B
    STA $02                     ; B15D
    LDA #$00                    ; B15F
    STA $03                     ; B161
    LDA #$01                    ; B163
    STA $06                     ; B165
    LDA #$01                    ; B167
    STA $07                     ; B169
    JSR QueueScreenBlockX2      ; B16B
    LDA TotalScoreDigits+1      ; B16E
    ASL A                       ; B171
    TAY                         ; B172
    LDA B195_ADF4,Y             ; B173
    STA $04                     ; B176
    LDA B195_ADF5,Y             ; B178
    STA $05                     ; B17B
    LDA #$54                    ; B17D
    STA $02                     ; B17F
    LDA #$00                    ; B181
    STA $03                     ; B183
    LDA #$01                    ; B185
    STA $06                     ; B187
    LDA #$01                    ; B189
    STA $07                     ; B18B
    JSR QueueScreenBlockX2      ; B18D
    LDA TotalScoreDigits        ; B190
    ASL A                       ; B193
    TAY                         ; B194
    LDA B195_ADF4,Y             ; B195
    STA $04                     ; B198
    LDA B195_ADF5,Y             ; B19A
    STA $05                     ; B19D
    LDA #$56                    ; B19F
    STA $02                     ; B1A1
    LDA #$00                    ; B1A3
    STA $03                     ; B1A5
    LDA #$01                    ; B1A7
    STA $06                     ; B1A9
    LDA #$01                    ; B1AB
    STA $07                     ; B1AD
    JSR QueueScreenBlockX2      ; B1AF
    RTS                         ; B1B2
DrawRoundScores:
; DrawRound1Score, DrawRound2Score, DrawRound3Score
    JSR DrawRound1Score         ; B1B3
    JSR DrawRound2Score         ; B1B6
    JSR DrawRound3Score         ; B1B9
    RTS                         ; B1BC
DrawRound1Score:
; evidence: draws digits $0587/$0586 at offsets $30/$32
    LDA Try1ScoreDigits+1       ; B1BD
    ASL A                       ; B1C0
    TAY                         ; B1C1
    LDA B195_ADF4,Y             ; B1C2
    STA $04                     ; B1C5
    LDA B195_ADF5,Y             ; B1C7
    STA $05                     ; B1CA
    LDA #$30                    ; B1CC
    STA $02                     ; B1CE
    LDA #$00                    ; B1D0
    STA $03                     ; B1D2
    LDA #$01                    ; B1D4
    STA $06                     ; B1D6
    LDA #$01                    ; B1D8
    STA $07                     ; B1DA
    JSR QueueScreenBlockX2      ; B1DC
    LDA Try1ScoreDigits         ; B1DF
    ASL A                       ; B1E2
    TAY                         ; B1E3
    LDA B195_ADF4,Y             ; B1E4
    STA $04                     ; B1E7
    LDA B195_ADF5,Y             ; B1E9
    STA $05                     ; B1EC
    LDA #$32                    ; B1EE
    STA $02                     ; B1F0
    LDA #$00                    ; B1F2
    STA $03                     ; B1F4
    LDA #$01                    ; B1F6
    STA $06                     ; B1F8
    LDA #$01                    ; B1FA
    STA $07                     ; B1FC
    JSR QueueScreenBlockX2      ; B1FE
    RTS                         ; B201
DrawRound2Score:
; evidence: draws digits $0589/$0588 at offsets $70/$72
    LDA Try2ScoreDigits+1       ; B202
    ASL A                       ; B205
    TAY                         ; B206
    LDA B195_ADF4,Y             ; B207
    STA $04                     ; B20A
    LDA B195_ADF5,Y             ; B20C
    STA $05                     ; B20F
    LDA #$70                    ; B211
    STA $02                     ; B213
    LDA #$00                    ; B215
    STA $03                     ; B217
    LDA #$01                    ; B219
    STA $06                     ; B21B
    LDA #$01                    ; B21D
    STA $07                     ; B21F
    JSR QueueScreenBlockX2      ; B221
    LDA Try2ScoreDigits         ; B224
    ASL A                       ; B227
    TAY                         ; B228
    LDA B195_ADF4,Y             ; B229
    STA $04                     ; B22C
    LDA B195_ADF5,Y             ; B22E
    STA $05                     ; B231
    LDA #$72                    ; B233
    STA $02                     ; B235
    LDA #$00                    ; B237
    STA $03                     ; B239
    LDA #$01                    ; B23B
    STA $06                     ; B23D
    LDA #$01                    ; B23F
    STA $07                     ; B241
    JSR QueueScreenBlockX2      ; B243
    RTS                         ; B246
DrawRound3Score:
; evidence: draws digits $058B/$058A at offsets $B0/$B2
    LDA Try3ScoreDigits+1       ; B247
    ASL A                       ; B24A
    TAY                         ; B24B
    LDA B195_ADF4,Y             ; B24C
    STA $04                     ; B24F
    LDA B195_ADF5,Y             ; B251
    STA $05                     ; B254
    LDA #$B0                    ; B256
    STA $02                     ; B258
    LDA #$00                    ; B25A
    STA $03                     ; B25C
    LDA #$01                    ; B25E
    STA $06                     ; B260
    LDA #$01                    ; B262
    STA $07                     ; B264
    JSR QueueScreenBlockX2      ; B266
    LDA Try3ScoreDigits         ; B269
    ASL A                       ; B26C
    TAY                         ; B26D
    LDA B195_ADF4,Y             ; B26E
    STA $04                     ; B271
    LDA B195_ADF5,Y             ; B273
    STA $05                     ; B276
    LDA #$B2                    ; B278
    STA $02                     ; B27A
    LDA #$00                    ; B27C
    STA $03                     ; B27E
    LDA #$01                    ; B280
    STA $06                     ; B282
    LDA #$01                    ; B284
    STA $07                     ; B286
    JSR QueueScreenBlockX2      ; B288
    RTS                         ; B28B
B195_B28C:
; data region $32B28C-$32B28C (table): bank 195 $B28C: byte 0 (clock digit 3) of the level-0 entry of the 4-byte level table $B28C, read by LDA $B28C,Y at $B2B6 in LoadLevelTimer with Y = LevelNumber * 4 (two ASL at $B2B3), followed by LDA $B28D,Y / $B28E,Y / $B28F,Y ($B2BC-$B2C8) with the same Y; those three bytes of entry 0 are marked read by the recordings and are not discarded-read addresses, so Y = 0 (level 0, the first level) occurred there; $B28C itself is also the discarded read after the RTS at $B28B, so its own flag is not the evidence
    .byte $03
B195_B28D:
    .byte $00
B195_B28E:
    .byte $01
B195_B28F:
    .byte $02
; data region $32B290-$32B2AF (table): entries 1-8 of the 4-byte level table $B28C (clock digits, required score digits), read by LoadLevelTimer ($B2B0, Y = LevelNumber * 4) from State41; LevelNumber goes 0-8 (StartNextLevel increments it, and type $14's handler ends the game with state $47 when it reaches 9)
    .byte $03,$00,$01,$06,$03,$00,$02,$00,$02,$05,$02,$00,$02,$05,$02,$04
    .byte $02,$05,$02,$08,$02,$00,$02,$08,$02,$00,$03,$00,$02,$00,$03,$02
LoadLevelTimer:
; evidence: from the 4-byte entry of level $058F in table $B28C: clock digits $0580/$057F and required score digits $0582/$0581; clears the clock's low digits $057D/$057E
    LDA LevelNumber             ; B2B0
    ASL A                       ; B2B3
    ASL A                       ; B2B4
    TAY                         ; B2B5
    LDA B195_B28C,Y             ; B2B6
    STA ClockDigits+3           ; B2B9
    LDA B195_B28D,Y             ; B2BC
    STA ClockDigits+2           ; B2BF
    LDA B195_B28E,Y             ; B2C2
    STA QualifyDigits+1         ; B2C5
    LDA B195_B28F,Y             ; B2C8
    STA QualifyDigits           ; B2CB
    LDA #$00                    ; B2CE
    STA ClockDigits             ; B2D0
    STA ClockDigits+1           ; B2D3
    RTS                         ; B2D6
CheckTimeUp:
; evidence: if $057D-$0580 are all zero: ClearObjectsAndSprites, SpawnType13InSlot0, sound $13, state $42
    LDA ClockDigits+3           ; B2D7
    BNE B195_B2FB               ; B2DA
    LDA ClockDigits+2           ; B2DC
    BNE B195_B2FB               ; B2DF
    LDA ClockDigits+1           ; B2E1
    BNE B195_B2FB               ; B2E4
    LDA ClockDigits             ; B2E6
    BNE B195_B2FB               ; B2E9
    JSR ClearObjectsAndSprites  ; B2EB
    JSR SpawnType13InSlot0      ; B2EE
    LDA #$13                    ; B2F1
    STA SndRequest              ; B2F3
    LDA #$42                    ; B2F6
    JSR SetStateMajor           ; B2F8
B195_B2FB:
    RTS                         ; B2FB
InitGameVars:
; evidence: sets $057B/$057C to $90 and zeroes level, round and score variables
    LDA #$90                    ; B2FC
    STA LeftSightY              ; B2FE
    STA RightSightY             ; B301
    LDA #$00                    ; B304
    STA LevelNumber             ; B306
    STA TryNumber               ; B309
    STA LevelNumber             ; B30C
    STA Try1ScoreDigits         ; B30F
    STA Try1ScoreDigits+1       ; B312
    STA Try2ScoreDigits         ; B315
    STA Try2ScoreDigits+1       ; B318
    STA Try3ScoreDigits         ; B31B
    STA Try3ScoreDigits+1       ; B31E
    STA TotalScoreDigits        ; B321
    STA TotalScoreDigits+1      ; B324
    STA TotalScoreDigits+2      ; B327
    STA Band64Flag              ; B32A
    STA Band96Flag              ; B32D
    RTS                         ; B330
SpawnDigitObject:
; evidence: spawn template type $10, digit $058D, X $059A, Y $90 in slots 1-19
    LDA #$10                    ; B331
    STA SpawnType               ; B333
    LDA #$4A                    ; B336
    STA SpawnSpriteAttr         ; B338
    LDA #$00                    ; B33B
    STA SpawnHitClass           ; B33D
    LDA DigitValue              ; B340
    STA SpawnAction             ; B343
    LDA DigitX                  ; B346
    STA SpawnX                  ; B349
    LDA #$90                    ; B34C
    STA SpawnY                  ; B34E
    LDA #$00                    ; B351
    STA SpawnXHi                ; B353
    STA SpawnYHi                ; B356
    LDA #$00                    ; B359
    STA SpawnAnimSet            ; B35B
    LDA #$00                    ; B35E
    STA SpawnAngle              ; B360
    LDA #$00                    ; B363
    STA SpawnFlags              ; B365
    LDA #$FF                    ; B368
    STA SpawnHealth             ; B36A
    LDA #$00                    ; B36D
    STA SpawnDamage             ; B36F
    LDA #$0A                    ; B372
    STA SpawnProBank            ; B374
    LDA #$0E                    ; B377
    STA SpawnFrameBank          ; B379
    LDA #$00                    ; B37C
    STA SpawnByte15             ; B37E
    LDA #$82                    ; B381
    STA $04                     ; B383
    LDA #$0F                    ; B385
    STA $05                     ; B387
    JSR SpawnObjectSlots1to19   ; B389
    RTS                         ; B38C
SpawnDigitObjectAlt:
; evidence: spawn template type $10, digit $058D, at fixed X $94, Y $62
    LDA #$10                    ; B38D
    STA SpawnType               ; B38F
    LDA #$4A                    ; B392
    STA SpawnSpriteAttr         ; B394
    LDA #$00                    ; B397
    STA SpawnHitClass           ; B399
    LDA DigitValue              ; B39C
    STA SpawnAction             ; B39F
    LDA #$94                    ; B3A2
    STA SpawnX                  ; B3A4
    LDA #$62                    ; B3A7
    STA SpawnY                  ; B3A9
    LDA #$00                    ; B3AC
    STA SpawnXHi                ; B3AE
    STA SpawnYHi                ; B3B1
    LDA #$00                    ; B3B4
    STA SpawnAnimSet            ; B3B6
    LDA #$00                    ; B3B9
    STA SpawnAngle              ; B3BB
    LDA #$00                    ; B3BE
    STA SpawnFlags              ; B3C0
    LDA #$FF                    ; B3C3
    STA SpawnHealth             ; B3C5
    LDA #$00                    ; B3C8
    STA SpawnDamage             ; B3CA
    LDA #$0A                    ; B3CD
    STA SpawnProBank            ; B3CF
    LDA #$0E                    ; B3D2
    STA SpawnFrameBank          ; B3D4
    LDA #$00                    ; B3D7
    STA SpawnByte15             ; B3D9
    LDA #$82                    ; B3DC
    STA $04                     ; B3DE
    LDA #$0F                    ; B3E0
    STA $05                     ; B3E2
    JSR SpawnObjectSlots1to19   ; B3E4
    RTS                         ; B3E7
SpawnType13Object:
; spawn template type $13 at X $7C, Y $60, slots 1-19
    LDA #$13                    ; B3E8
    STA SpawnType               ; B3EA
    LDA #$0A                    ; B3ED
    STA SpawnSpriteAttr         ; B3EF
    LDA #$00                    ; B3F2
    STA SpawnHitClass           ; B3F4
    LDA #$00                    ; B3F7
    STA SpawnAction             ; B3F9
    LDA #$7C                    ; B3FC
    STA SpawnX                  ; B3FE
    LDA #$60                    ; B401
    STA SpawnY                  ; B403
    LDA #$00                    ; B406
    STA SpawnXHi                ; B408
    STA SpawnYHi                ; B40B
    LDA #$00                    ; B40E
    STA SpawnAnimSet            ; B410
    LDA #$00                    ; B413
    STA SpawnAngle              ; B415
    LDA #$00                    ; B418
    STA SpawnFlags              ; B41A
    LDA #$FF                    ; B41D
    STA SpawnHealth             ; B41F
    LDA #$00                    ; B422
    STA SpawnDamage             ; B424
    LDA #$0A                    ; B427
    STA SpawnProBank            ; B429
    LDA #$0E                    ; B42C
    STA SpawnFrameBank          ; B42E
    LDA #$00                    ; B431
    STA SpawnByte15             ; B433
    LDA #$82                    ; B436
    STA $04                     ; B438
    LDA #$0F                    ; B43A
    STA $05                     ; B43C
    JSR SpawnObjectSlots1to19   ; B43E
    RTS                         ; B441
SpawnType14Object:
; evidence: spawn template type $14 at X $80, Y $60
    LDA #$14                    ; B442
    STA SpawnType               ; B444
    LDA #$4A                    ; B447
    STA SpawnSpriteAttr         ; B449
    LDA #$00                    ; B44C
    STA SpawnHitClass           ; B44E
    LDA #$00                    ; B451
    STA SpawnAction             ; B453
    LDA #$80                    ; B456
    STA SpawnX                  ; B458
    LDA #$60                    ; B45B
    STA SpawnY                  ; B45D
    LDA #$00                    ; B460
    STA SpawnXHi                ; B462
    STA SpawnYHi                ; B465
    LDA #$00                    ; B468
    STA SpawnAnimSet            ; B46A
    LDA #$00                    ; B46D
    STA SpawnAngle              ; B46F
    LDA #$00                    ; B472
    STA SpawnFlags              ; B474
    LDA #$FF                    ; B477
    STA SpawnHealth             ; B479
    LDA #$00                    ; B47C
    STA SpawnDamage             ; B47E
    LDA #$0A                    ; B481
    STA SpawnProBank            ; B483
    LDA #$0E                    ; B486
    STA SpawnFrameBank          ; B488
    LDA #$00                    ; B48B
    STA SpawnByte15             ; B48D
    LDA #$82                    ; B490
    STA $04                     ; B492
    LDA #$0F                    ; B494
    STA $05                     ; B496
    JSR SpawnObjectSlots1to19   ; B498
    RTS                         ; B49B
SpawnType11Object:
; spawn template type $11 at X $80, Y $80, slots 1-19
    LDA #$11                    ; B49C
    STA SpawnType               ; B49E
    LDA #$4A                    ; B4A1
    STA SpawnSpriteAttr         ; B4A3
    LDA #$00                    ; B4A6
    STA SpawnHitClass           ; B4A8
    LDA #$00                    ; B4AB
    STA SpawnAction             ; B4AD
    LDA #$80                    ; B4B0
    STA SpawnX                  ; B4B2
    LDA #$80                    ; B4B5
    STA SpawnY                  ; B4B7
    LDA #$00                    ; B4BA
    STA SpawnXHi                ; B4BC
    STA SpawnYHi                ; B4BF
    LDA #$00                    ; B4C2
    STA SpawnAnimSet            ; B4C4
    LDA #$00                    ; B4C7
    STA SpawnAngle              ; B4C9
    LDA #$00                    ; B4CC
    STA SpawnFlags              ; B4CE
    LDA #$FF                    ; B4D1
    STA SpawnHealth             ; B4D3
    LDA #$00                    ; B4D6
    STA SpawnDamage             ; B4D8
    LDA #$0A                    ; B4DB
    STA SpawnProBank            ; B4DD
    LDA #$0E                    ; B4E0
    STA SpawnFrameBank          ; B4E2
    LDA #$00                    ; B4E5
    STA SpawnByte15             ; B4E7
    LDA #$82                    ; B4EA
    STA $04                     ; B4EC
    LDA #$0F                    ; B4EE
    STA $05                     ; B4F0
    JSR SpawnObjectSlots1to19   ; B4F2
    RTS                         ; B4F5
SpawnType12Object:
; spawn template type $12 at X $80, Y $80, slots 1-19 (called by a handler when its animation ends)
    LDA #$12                    ; B4F6
    STA SpawnType               ; B4F8
    LDA #$4A                    ; B4FB
    STA SpawnSpriteAttr         ; B4FD
    LDA #$00                    ; B500
    STA SpawnHitClass           ; B502
    LDA #$00                    ; B505
    STA SpawnAction             ; B507
    LDA #$80                    ; B50A
    STA SpawnX                  ; B50C
    LDA #$80                    ; B50F
    STA SpawnY                  ; B511
    LDA #$00                    ; B514
    STA SpawnXHi                ; B516
    STA SpawnYHi                ; B519
    LDA #$00                    ; B51C
    STA SpawnAnimSet            ; B51E
    LDA #$00                    ; B521
    STA SpawnAngle              ; B523
    LDA #$00                    ; B526
    STA SpawnFlags              ; B528
    LDA #$FF                    ; B52B
    STA SpawnHealth             ; B52D
    LDA #$00                    ; B530
    STA SpawnDamage             ; B532
    LDA #$0A                    ; B535
    STA SpawnProBank            ; B537
    LDA #$0E                    ; B53A
    STA SpawnFrameBank          ; B53C
    LDA #$00                    ; B53F
    STA SpawnByte15             ; B541
    LDA #$82                    ; B544
    STA $04                     ; B546
    LDA #$0F                    ; B548
    STA $05                     ; B54A
    JSR SpawnObjectSlots1to19   ; B54C
    RTS                         ; B54F
SpawnType15Object:
; evidence: spawn template type $15 at X $80, Y $80
    LDA #$15                    ; B550
    STA SpawnType               ; B552
    LDA #$6A                    ; B555
    STA SpawnSpriteAttr         ; B557
    LDA #$00                    ; B55A
    STA SpawnHitClass           ; B55C
    LDA #$00                    ; B55F
    STA SpawnAction             ; B561
    LDA #$80                    ; B564
    STA SpawnX                  ; B566
    LDA #$80                    ; B569
    STA SpawnY                  ; B56B
    LDA #$00                    ; B56E
    STA SpawnXHi                ; B570
    STA SpawnYHi                ; B573
    LDA #$00                    ; B576
    STA SpawnAnimSet            ; B578
    LDA #$00                    ; B57B
    STA SpawnAngle              ; B57D
    LDA #$00                    ; B580
    STA SpawnFlags              ; B582
    LDA #$FF                    ; B585
    STA SpawnHealth             ; B587
    LDA #$00                    ; B58A
    STA SpawnDamage             ; B58C
    LDA #$0A                    ; B58F
    STA SpawnProBank            ; B591
    LDA #$0E                    ; B594
    STA SpawnFrameBank          ; B596
    LDA #$00                    ; B599
    STA SpawnByte15             ; B59B
    LDA #$82                    ; B59E
    STA $04                     ; B5A0
    LDA #$0F                    ; B5A2
    STA $05                     ; B5A4
    JSR SpawnObjectSlots1to19   ; B5A6
    RTS                         ; B5A9
DrawZeroDigits:
; QueueTileAt059B (digit 0 block $0014) at offsets $18, $1A, $58, $5A, $36
    LDA #$00                    ; B5AA
    STA ZeroDigitOffset+1       ; B5AC
    LDA #$18                    ; B5AF
    STA ZeroDigitOffset         ; B5B1
    JSR QueueTileAt059B         ; B5B4
    LDA #$1A                    ; B5B7
    STA ZeroDigitOffset         ; B5B9
    JSR QueueTileAt059B         ; B5BC
    LDA #$58                    ; B5BF
    STA ZeroDigitOffset         ; B5C1
    JSR QueueTileAt059B         ; B5C4
    LDA #$5A                    ; B5C7
    STA ZeroDigitOffset         ; B5C9
    JSR QueueTileAt059B         ; B5CC
    LDA #$36                    ; B5CF
    STA ZeroDigitOffset         ; B5D1
    JSR QueueTileAt059B         ; B5D4
    RTS                         ; B5D7
QueueTileAt059B:
; evidence: queues a 1x1 block from data pointer $0014 at screen offset $059B/$059C
    LDA #$14                    ; B5D8
    STA $04                     ; B5DA
    LDA #$00                    ; B5DC
    STA $05                     ; B5DE
    LDA ZeroDigitOffset         ; B5E0
    STA $02                     ; B5E3
    LDA ZeroDigitOffset+1       ; B5E5
    STA $03                     ; B5E8
    LDA #$01                    ; B5EA
    STA $06                     ; B5EC
    LDA #$01                    ; B5EE
    STA $07                     ; B5F0
    JSR QueueScreenBlockX2      ; B5F2
    RTS                         ; B5F5
DrawClockSprites:
; clock digits $0580, $057F, $057E, $057D as sprites (table $B6A2) at Y $B3, X $AC/$B4/$C4/$CC
    LDA #$00                    ; B5F6
    STA Addr8000Bank            ; B5F8
    JSR MapRom8000              ; B5FA
    LDA #$80                    ; B5FD
    STA $00                     ; B5FF
    LDA #$00                    ; B601
    STA $01                     ; B603
    LDA #$89                    ; B605
    STA SpawnSpriteAttr         ; B607
    JSR SetSpriteChrBanks       ; B60A
    LDA #<LE577                 ; B60D
    STA $04                     ; B60F
    LDA #>LE577                 ; B611
    STA $05                     ; B613
    LDA #$00                    ; B615
    CLC                         ; B617
    ADC #$14                    ; B618
    STA $02                     ; B61A
    LDA #$04                    ; B61C
    ADC #$00                    ; B61E
    STA $03                     ; B620
    LDA #$04                    ; B622
    STA $06                     ; B624
    LDA #$00                    ; B626
    STA $07                     ; B628
    JSR CopyMemory              ; B62A
    LDA #$B3                    ; B62D
    STA SpawnY                  ; B62F
    LDA #$AC                    ; B632
    STA SpawnX                  ; B634
    LDA #$00                    ; B637
    STA SpawnFlags              ; B639
    LDA #$89                    ; B63C
    STA SpawnSpriteAttr         ; B63E
    LDY ClockDigits+3           ; B641
    LDA B195_B6A2,Y             ; B644
    JSR DrawSpriteByIndex       ; B647
    LDA #$B3                    ; B64A
    STA SpawnY                  ; B64C
    LDA #$B4                    ; B64F
    STA SpawnX                  ; B651
    LDA #$00                    ; B654
    STA SpawnFlags              ; B656
    LDA #$89                    ; B659
    STA SpawnSpriteAttr         ; B65B
    LDY ClockDigits+2           ; B65E
    LDA B195_B6A2,Y             ; B661
    JSR DrawSpriteByIndex       ; B664
    LDA #$B3                    ; B667
    STA SpawnY                  ; B669
    LDA #$C4                    ; B66C
    STA SpawnX                  ; B66E
    LDA #$00                    ; B671
    STA SpawnFlags              ; B673
    LDA #$89                    ; B676
    STA SpawnSpriteAttr         ; B678
    LDY ClockDigits+1           ; B67B
    LDA B195_B6A2,Y             ; B67E
    JSR DrawSpriteByIndex       ; B681
    LDA #$B3                    ; B684
    STA SpawnY                  ; B686
    LDA #$CC                    ; B689
    STA SpawnX                  ; B68B
    LDA #$00                    ; B68E
    STA SpawnFlags              ; B690
    LDA #$89                    ; B693
    STA SpawnSpriteAttr         ; B695
    LDY ClockDigits             ; B698
    LDA B195_B6A2,Y             ; B69B
    JSR DrawSpriteByIndex       ; B69E
    RTS                         ; B6A1
B195_B6A2:
; data region $32B6A2-$32B6A2 (table): bank 195 $B6A2: entry 0 (sprite $13, digit 0) of the 10-byte clock digit sprite table $B6A2-$B6AB, read by LDA $B6A2,Y at $B644/$B661/$B67E/$B69B (then JSR DrawSpriteByIndex) with Y = ClockDigits+3 ... ClockDigits+0, decimal digits 0-9; a digit of 0 is certain: LoadLevelTimer stores 0 to ClockDigits and ClockDigits+1 ($B2CE-$B2D3) at every level start and the drawer shows all four digits; entries 1-9 are marked read by the recordings; $B6A2 itself is also the discarded read after the RTS at $B6A1, so its own flag is not the evidence
    .incbin "baserom.bin", $32B6A2, $095E   ; 0% read by CPU
