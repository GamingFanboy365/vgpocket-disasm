; Leap -- bank $097, file $12E000-$12FFFF, CPU $A000-$BFFF
; code 5534 bytes, CPU data 825, graphics 0, untouched 2289
.segment "BANK_097"

; data region $12E000-$12E000 (unused): bank 097 $A000: bank number byte $0E (twice the bank's place in the module, the value the game stores in Addr8000Bank for MapRom8000, which halves it); never read in the recordings and no absolute operand for it in the module's code
    .byte $0E
B097_A001:
    .addr B097_A00F             ; A001
    .addr B097_AEB2             ; A003
    .addr B097_B4E1             ; A005
    .addr B097_B516             ; A007
    .addr B097_B528             ; A009
    .addr B097_B538             ; A00B
    .addr B097_B54A             ; A00D
B097_A00F:
    .addr B097_A011             ; A00F
B097_A011:
    .addr B097_A013             ; A011
B097_A013:
    .addr B097_A033             ; A013
    .addr B097_A057             ; A015
    .addr B097_A07B             ; A017
    .addr B097_A087             ; A019
    .addr B097_A093             ; A01B
    .addr B097_A0C5             ; A01D
    .addr B097_A0F7             ; A01F
    .addr B097_A103             ; A021
    .addr B097_A10F             ; A023
    .addr B097_A196             ; A025
    .addr B097_A405             ; A027
    .addr B097_A411             ; A029
    .addr B097_A41D             ; A02B
    .addr B097_A4BB             ; A02D
; data region $12E02F-$12E032 (unused): entries 14 and 15 ($A559, $A565) of the action list $A013 (type 0 descriptor $A00F); EVTCVTFun reads entry EVTAction*2, and type-0 objects only get actions 0, 1, 4, 5, 8, 9, $C and $D (every store to EVTAction $0810 in banks 090-09F, decoded or not, is LDA # of one of these values except LDA #$02 at $B571 in the type-6 handler $B567; InitObject $ED74 takes the spawn record byte +1, which is 0 in all map object records and 0 or 1 in the records the code builds at $0C02)
    .addr B097_A559             ; A02F
    .addr B097_A565             ; A031
B097_A033:
    .addr B097_A041             ; A033
    .byte $10,$02,$00,$00,$00,$00
B097_A03B:
    .byte $0D,$0D
B097_A03D:
    .byte $04
B097_A03E:
    .byte $02
B097_A03F:
    .byte $0D,$1D
B097_A041:
    JSR CheckPlayerAtScreenTop  ; A041
    BCC B097_A047               ; A044
    RTS                         ; A046
B097_A047:
    JSR HandlePlayerContact     ; A047
    BCC B097_A04D               ; A04A
    RTS                         ; A04C
B097_A04D:
    JSR UpdateHurtStandLeft     ; A04D
    JSR ReadPadStandLeft        ; A050
    JSR CheckFallStandLeft      ; A053
    RTS                         ; A056
B097_A057:
; data region $12E057-$12E057 (table): bank 097 $A057: low byte of the handler word $A065 at +0 of action record $A057 (object type 0, group 0, set 0, action 1: entry 1 of action list $A013), read by EVTCVTFun $E9A7 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A058 at $E9AD; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A065 runs), so this byte is really read; it is also the discarded read after the RTS at $A056, which is why its own flag proves nothing
    .addr B097_A065             ; A057
    .byte $10,$02,$00,$00,$00,$00
B097_A05F:
    .byte $0C,$0C
B097_A061:
    .byte $04
B097_A062:
    .byte $02
B097_A063:
    .byte $0C,$1C
B097_A065:
    JSR CheckPlayerAtScreenTop  ; A065
    BCC B097_A06B               ; A068
    RTS                         ; A06A
B097_A06B:
    JSR HandlePlayerContact     ; A06B
    BCC B097_A071               ; A06E
    RTS                         ; A070
B097_A071:
    JSR UpdateHurtStandRight    ; A071
    JSR ReadPadStandRight       ; A074
    JSR CheckFallStandRight     ; A077
    RTS                         ; A07A
B097_A07B:
; data region $12E07B-$12E07B (unused): bank 097 $A07B: first byte (low byte of the handler word $A086) of the action-2 record $A07B of object type 0, whose other bytes are noted as unused at $A07C: the record is named only by entry 2 (word at $A017) of the action list $A013, and a type-0 object only gets actions 0, 1, 4, 5, 8, 9, $C and $D (the EVTAction stores are listed in the note at $A07C), so EVTCVTFun never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $A07B anywhere else and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $A07A
    .addr B097_A086             ; A07B
    .byte $10,$03,$00,$00,$00,$00,$03,$04,$05
B097_A086:
    .byte $60
B097_A087:
    .addr B097_A092             ; A087
    .byte $10,$03,$00,$00,$00,$00,$03,$04,$05
B097_A092:
    .byte $60
B097_A093:
    .addr B097_A0A5             ; A093
    .byte $08,$04,$00,$00,$00,$FF
B097_A09B:
    .byte $04,$05,$06,$07
B097_A09F:
    .byte $08
B097_A0A0:
    .byte $04
B097_A0A1:
    .byte $04,$15,$06,$17
B097_A0A5:
    JSR CheckPlayerAtScreenTop  ; A0A5
    BCC B097_A0AB               ; A0A8
    RTS                         ; A0AA
B097_A0AB:
    JSR HandlePlayerContact     ; A0AB
    BCC B097_A0B1               ; A0AE
    RTS                         ; A0B0
B097_A0B1:
    JSR UpdateHurtWalkLeft      ; A0B1
    JSR ReadPadWalkLeft         ; A0B4
    JSR CheckFallWalkLeft       ; A0B7
    JSR CheckObjectHitsWall     ; A0BA
    BCS B097_A0C0               ; A0BD
    RTS                         ; A0BF
B097_A0C0:
    JSR StopObjectX             ; A0C0
    RTS                         ; A0C3
; data region $12E0C4-$12E0C4 (unused): bank 097 $A0C4: a second RTS ($60) directly after the RTS at $A0C3 that ends the routine before it, followed by the action record $A0C5; control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $A0C4 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $A0C3
    .byte $60
B097_A0C5:
    .addr B097_A0D7             ; A0C5
    .byte $08,$04,$00,$00,$00,$01
B097_A0CD:
    .byte $00,$01,$02,$03
B097_A0D1:
    .byte $08
B097_A0D2:
    .byte $04
B097_A0D3:
    .byte $00,$11,$02,$13
B097_A0D7:
    JSR CheckPlayerAtScreenTop  ; A0D7
    BCC B097_A0DD               ; A0DA
    RTS                         ; A0DC
B097_A0DD:
    JSR HandlePlayerContact     ; A0DD
    BCC B097_A0E3               ; A0E0
    RTS                         ; A0E2
B097_A0E3:
    JSR UpdateHurtWalkRight     ; A0E3
    JSR ReadPadWalkRight        ; A0E6
    JSR CheckFallWalkRight      ; A0E9
    JSR CheckObjectHitsWall     ; A0EC
    BCS B097_A0F2               ; A0EF
    RTS                         ; A0F1
B097_A0F2:
    JSR StopObjectX             ; A0F2
    RTS                         ; A0F5
; data region $12E0F6-$12E0F6 (unused): bank 097 $A0F6: a second RTS ($60) directly after the RTS at $A0F5 that ends the routine before it, followed by the action record $A0F7; control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $A0F6 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $A0F5
    .byte $60
B097_A0F7:
; data region $12E0F7-$12E10E (unused): action records $A0F7 and $A103 (entries 6 and 7 of the action list $A013): handler pointers $A102/$A10E (an RTS byte each), frame time 8, 3 frames; type-0 objects only get actions 0, 1, 4, 5, 8, 9, $C and $D (every store to EVTAction $0810 in banks 090-09F, decoded or not, is LDA # of one of these values except LDA #$02 at $B571 in the type-6 handler $B567; InitObject $ED74 takes the spawn record byte +1, which is 0 in all map object records and 0 or 1 in the records the code builds at $0C02)
    .addr B097_A102             ; A0F7
    .byte $08,$03,$00,$00,$00,$01,$03,$04
B097_A101:
    .byte $05
B097_A102:
    .byte $60
B097_A103:
    .addr B097_A10E             ; A103
    .byte $08,$03,$00,$00,$00,$01,$03,$04,$05
B097_A10E:
    .byte $60
B097_A10F:
    .addr B097_A117             ; A10F
    .byte $10,$02,$00,$FE,$00,$00
B097_A117:
    JSR CheckPlayerAtScreenTop  ; A117
    BCC B097_A11D               ; A11A
    RTS                         ; A11C
B097_A11D:
    JSR HandlePlayerContact     ; A11D
    BCC B097_A123               ; A120
    RTS                         ; A122
B097_A123:
    JSR CheckObjectHitsCeiling  ; A123
    JSR StopObjectX             ; A126
    LDA #$00                    ; A129
    STA AirSteering             ; A12B
    JSR SteerRightInJump        ; A12E
    JSR SteerLeftInJump         ; A131
    JSR UpdateHurtJump          ; A134
    JSR CheckObjectHitsWall     ; A137
    JSR SetObjectGravityCopy    ; A13A
    LDA ObjStepYLo,X            ; A13D
    CMP #$80                    ; A140
    BCS B097_A191               ; A142
    JSR CapFallSpeed            ; A144
    JSR CheckObjectOnFloor      ; A147
    BCC B097_A191               ; A14A
    LDA ObjFlags,X              ; A14C
    AND #$40                    ; A14F
    CMP #$40                    ; A151
    BEQ B097_A173               ; A153
    LDA #$00                    ; A155
    STA EVTAction,X             ; A157
    LDA EVTConvert,X            ; A15A
    AND #$8F                    ; A15D
    ORA #$80                    ; A15F
    STA EVTConvert,X            ; A161
    LDA ObjFlags,X              ; A164
    AND #$BF                    ; A167
    STA ObjFlags,X              ; A169
    JSR AddLife                 ; A16C
    JSR CheckBounceFloorLeft    ; A16F
    RTS                         ; A172
B097_A173:
    LDA #$01                    ; A173
    STA EVTAction,X             ; A175
    LDA EVTConvert,X            ; A178
    AND #$8F                    ; A17B
    ORA #$80                    ; A17D
    STA EVTConvert,X            ; A17F
    LDA ObjFlags,X              ; A182
    AND #$BF                    ; A185
    STA ObjFlags,X              ; A187
    JSR AddLife                 ; A18A
    JSR CheckBounceFloorRight   ; A18D
    RTS                         ; A190
B097_A191:
    JSR CheckPlayerAtScreenBottom; A191
    RTS                         ; A194
; data region $12E195-$12E195 (unused): bank 097 $A195: a second RTS ($60) directly after the RTS at $A194 that ends the routine before it, followed by the action record $A196; control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $A195 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $A194
    .byte $60
B097_A196:
; data region $12E196-$12E196 (table): first byte (handler pointer low byte) of the action record $A196, entry 9 of the action list $A013, read by EVTCVTFun when an object is in action 9 (set by CheckBounceFloorRight $A769 at $A77A and at $A79A/$A7BA/$A8AD); no recording reached action 9
    .addr B097_A19E             ; A196
    .byte $10,$02,$00,$FE,$00,$00
B097_A19E:
    JSR CheckPlayerAtScreenTop  ; A19E
    BCC B097_A1A4               ; A1A1
    RTS                         ; A1A3
B097_A1A4:
    JSR HandlePlayerContact     ; A1A4
    BCC B097_A1AA               ; A1A7
    RTS                         ; A1A9
B097_A1AA:
    JSR CheckObjectHitsCeiling  ; A1AA
    JSR StopObjectX             ; A1AD
    LDA #$00                    ; A1B0
    STA AirSteering             ; A1B2
    JSR SteerRightInRightJump   ; A1B5
    JSR SteerLeftInRightJump    ; A1B8
    JSR UpdateHurtJumpRight     ; A1BB
    JSR CheckObjectHitsWall     ; A1BE
    JSR SetObjectGravityCopy    ; A1C1
    LDA ObjStepYLo,X            ; A1C4
    CMP #$80                    ; A1C7
    BCS B097_A218               ; A1C9
    JSR CapFallSpeed            ; A1CB
    JSR CheckObjectOnFloor      ; A1CE
    BCC B097_A218               ; A1D1
    LDA ObjFlags,X              ; A1D3
    AND #$40                    ; A1D6
    CMP #$40                    ; A1D8
    BEQ B097_A1FA               ; A1DA
    LDA #$01                    ; A1DC
    STA EVTAction,X             ; A1DE
    LDA EVTConvert,X            ; A1E1
    AND #$8F                    ; A1E4
    ORA #$80                    ; A1E6
    STA EVTConvert,X            ; A1E8
    LDA ObjFlags,X              ; A1EB
    AND #$BF                    ; A1EE
    STA ObjFlags,X              ; A1F0
    JSR AddLife                 ; A1F3
    JSR CheckBounceFloorRight   ; A1F6
    RTS                         ; A1F9
B097_A1FA:
    LDA #$00                    ; A1FA
    STA EVTAction,X             ; A1FC
    LDA EVTConvert,X            ; A1FF
    AND #$8F                    ; A202
    ORA #$80                    ; A204
    STA EVTConvert,X            ; A206
    LDA ObjFlags,X              ; A209
    AND #$BF                    ; A20C
    STA ObjFlags,X              ; A20E
    JSR AddLife                 ; A211
    JSR CheckBounceFloorLeft    ; A214
    RTS                         ; A217
B097_A218:
; data region $12E218-$12E21A (code): handler $A19E of action 9 (record $A196): JSR $B4B9 at $A218, the target of the BCS/BCC at $A1C9/$A1D1, followed by RTS
    JSR CheckPlayerAtScreenBottom; A218
    RTS                         ; A21B
    .byte $60
ReadPadStandRight:
; frog action 1: A + Down over a floor without bit 6 drops 8 pixels (action $0D); A jumps (action 9); Right walks right (5), Left walks left (4)
    LDA PadHeld                 ; A21D
    AND #$84                    ; A21F
    CMP #$84                    ; A221
    BNE B097_A24B               ; A223
    JSR CheckSolidFloorBelow    ; A225
    BCS B097_A24B               ; A228
    LDA EVTYPosiL,X             ; A22A
    CLC                         ; A22D
    ADC #$08                    ; A22E
    STA EVTYPosiL,X             ; A230
    LDA ObjYHi,X                ; A233
    ADC #$00                    ; A236
    STA ObjYHi,X                ; A238
    LDA #$0D                    ; A23B
    STA EVTAction,X             ; A23D
    LDA EVTConvert,X            ; A240
    AND #$8F                    ; A243
    ORA #$80                    ; A245
    STA EVTConvert,X            ; A247
    RTS                         ; A24A
B097_A24B:
    LDA PadPressed              ; A24B
    AND #$80                    ; A24D
    BEQ B097_A261               ; A24F
    LDA #$09                    ; A251
    STA EVTAction,X             ; A253
    LDA EVTConvert,X            ; A256
    AND #$8F                    ; A259
    ORA #$80                    ; A25B
    STA EVTConvert,X            ; A25D
    RTS                         ; A260
B097_A261:
    LDA PadHeld                 ; A261
    AND #$0F                    ; A263
    JSR JumpTableA              ; A265
    .word HeldNone              ; A268
    .word HeldRight             ; A26A
    .word HeldLeft              ; A26C
    .word HeldOther             ; A26E
    .word HeldOther             ; A270
    .word HeldOther             ; A272
    .word HeldOther             ; A274
    .word HeldOther             ; A276
    .word HeldOther             ; A278
    .word HeldOther             ; A27A
    .word HeldOther             ; A27C
; data region $12E27E-$12E287 (table): entries 11-15 of the JumpTableA table at $A268 (16 words, index PadHeld AND #$0F, so all 16 can be read; the entries for button combinations no recording held)
    .word HeldOther             ; A27E
    .word HeldOther             ; A280
    .word HeldOther             ; A282
    .word HeldOther             ; A284
    .word HeldOther             ; A286
HeldNone:
    RTS                         ; A288
HeldRight:
    LDA #$05                    ; A289
    STA EVTAction,X             ; A28B
    LDA EVTConvert,X            ; A28E
    AND #$8F                    ; A291
    ORA #$80                    ; A293
    STA EVTConvert,X            ; A295
    RTS                         ; A298
HeldLeft:
    LDA #$04                    ; A299
    STA EVTAction,X             ; A29B
    LDA EVTConvert,X            ; A29E
    AND #$8F                    ; A2A1
    ORA #$80                    ; A2A3
    STA EVTConvert,X            ; A2A5
    RTS                         ; A2A8
HeldOther:
    RTS                         ; A2A9
ReadPadWalkRight:
; frog action 5: A jumps (action 9); no direction stands (1); Left walks left (4)
    LDA PadPressed              ; A2AA
    AND #$80                    ; A2AC
    BEQ B097_A2C0               ; A2AE
    LDA #$09                    ; A2B0
    STA EVTAction,X             ; A2B2
    LDA EVTConvert,X            ; A2B5
    AND #$8F                    ; A2B8
    ORA #$80                    ; A2BA
    STA EVTConvert,X            ; A2BC
    RTS                         ; A2BF
B097_A2C0:
    LDA PadHeld                 ; A2C0
    AND #$0F                    ; A2C2
    JSR JumpTableA              ; A2C4
    .word HeldNone_2            ; A2C7
    .word HeldRight_2           ; A2C9
    .word HeldLeft_2            ; A2CB
    .word HeldOther_2           ; A2CD
    .word HeldOther_2           ; A2CF
    .word HeldOther_2           ; A2D1
    .word HeldOther_2           ; A2D3
    .word HeldOther_2           ; A2D5
    .word HeldOther_2           ; A2D7
; data region $12E2D9-$12E2E6 (table): entries 9-15 of the JumpTableA table at $A2C7 (16 words, index PadHeld AND #$0F, so all 16 can be read; the entries for button combinations no recording held)
    .word HeldOther_2           ; A2D9
    .word HeldOther_2           ; A2DB
    .word HeldOther_2           ; A2DD
    .word HeldOther_2           ; A2DF
    .word HeldOther_2           ; A2E1
    .word HeldOther_2           ; A2E3
    .word HeldOther_2           ; A2E5
HeldNone_2:
    LDA #$01                    ; A2E7
    STA EVTAction,X             ; A2E9
    LDA EVTConvert,X            ; A2EC
    AND #$8F                    ; A2EF
    ORA #$80                    ; A2F1
    STA EVTConvert,X            ; A2F3
    RTS                         ; A2F6
HeldRight_2:
    RTS                         ; A2F7
HeldLeft_2:
    LDA #$04                    ; A2F8
    STA EVTAction,X             ; A2FA
    LDA EVTConvert,X            ; A2FD
    AND #$8F                    ; A300
    ORA #$80                    ; A302
    STA EVTConvert,X            ; A304
    RTS                         ; A307
HeldOther_2:
    RTS                         ; A308
ReadPadStandLeft:
; frog action 0: A + Down over a floor without bit 6 drops 8 pixels (action $0C); A jumps (action 8); Right walks right (5), Left walks left (4)
    LDA PadHeld                 ; A309
    AND #$84                    ; A30B
    CMP #$84                    ; A30D
    BNE B097_A337               ; A30F
    JSR CheckSolidFloorBelow    ; A311
    BCS B097_A337               ; A314
    LDA EVTYPosiL,X             ; A316
    CLC                         ; A319
    ADC #$08                    ; A31A
    STA EVTYPosiL,X             ; A31C
    LDA ObjYHi,X                ; A31F
    ADC #$00                    ; A322
    STA ObjYHi,X                ; A324
    LDA #$0C                    ; A327
    STA EVTAction,X             ; A329
    LDA EVTConvert,X            ; A32C
    AND #$8F                    ; A32F
    ORA #$80                    ; A331
    STA EVTConvert,X            ; A333
    RTS                         ; A336
B097_A337:
    LDA PadPressed              ; A337
    AND #$80                    ; A339
    BEQ B097_A34D               ; A33B
    LDA #$08                    ; A33D
    STA EVTAction,X             ; A33F
    LDA EVTConvert,X            ; A342
    AND #$8F                    ; A345
    ORA #$80                    ; A347
    STA EVTConvert,X            ; A349
    RTS                         ; A34C
B097_A34D:
    LDA PadHeld                 ; A34D
    AND #$0F                    ; A34F
    JSR JumpTableA              ; A351
    .word HeldNone_3            ; A354
    .word HeldRight_3           ; A356
    .word HeldLeft_3            ; A358
    .word HeldOther_3           ; A35A
    .word HeldOther_3           ; A35C
    .word HeldOther_3           ; A35E
    .word HeldOther_3           ; A360
    .word HeldOther_3           ; A362
    .word HeldOther_3           ; A364
    .word HeldOther_3           ; A366
    .word HeldOther_3           ; A368
; data region $12E36A-$12E373 (table): entries 11-15 of the JumpTableA table at $A354 (16 words, index PadHeld AND #$0F, so all 16 can be read; the entries for button combinations no recording held)
    .word HeldOther_3           ; A36A
    .word HeldOther_3           ; A36C
    .word HeldOther_3           ; A36E
    .word HeldOther_3           ; A370
    .word HeldOther_3           ; A372
HeldNone_3:
    RTS                         ; A374
HeldRight_3:
    LDA #$05                    ; A375
    STA EVTAction,X             ; A377
    LDA EVTConvert,X            ; A37A
    AND #$8F                    ; A37D
    ORA #$80                    ; A37F
    STA EVTConvert,X            ; A381
    RTS                         ; A384
HeldLeft_3:
    LDA #$04                    ; A385
    STA EVTAction,X             ; A387
    LDA EVTConvert,X            ; A38A
    AND #$8F                    ; A38D
    ORA #$80                    ; A38F
    STA EVTConvert,X            ; A391
    RTS                         ; A394
HeldOther_3:
    RTS                         ; A395
ReadPadWalkLeft:
; frog action 4: A jumps (action 8); no direction stands (0); Right walks right (5)
    LDA PadPressed              ; A396
    AND #$80                    ; A398
    BEQ B097_A3AC               ; A39A
    LDA #$08                    ; A39C
    STA EVTAction,X             ; A39E
    LDA EVTConvert,X            ; A3A1
    AND #$8F                    ; A3A4
    ORA #$80                    ; A3A6
    STA EVTConvert,X            ; A3A8
    RTS                         ; A3AB
B097_A3AC:
    LDA PadHeld                 ; A3AC
    AND #$0F                    ; A3AE
    JSR JumpTableA              ; A3B0
    .word HeldNone_4            ; A3B3
    .word HeldRight_4           ; A3B5
    .word HeldLeft_4            ; A3B7
    .word HeldOther_4           ; A3B9
    .word HeldOther_4           ; A3BB
    .word HeldOther_4           ; A3BD
    .word HeldOther_4           ; A3BF
    .word HeldOther_4           ; A3C1
    .word HeldOther_4           ; A3C3
; data region $12E3C5-$12E3D2 (table): entries 9-15 of the JumpTableA table at $A3B3 (16 words, index PadHeld AND #$0F, so all 16 can be read; the entries for button combinations no recording held)
    .word HeldOther_4           ; A3C5
    .word HeldOther_4           ; A3C7
    .word HeldOther_4           ; A3C9
    .word HeldOther_4           ; A3CB
    .word HeldOther_4           ; A3CD
    .word HeldOther_4           ; A3CF
    .word HeldOther_4           ; A3D1
HeldNone_4:
    LDA #$00                    ; A3D3
    STA EVTAction,X             ; A3D5
    LDA EVTConvert,X            ; A3D8
    AND #$8F                    ; A3DB
    ORA #$80                    ; A3DD
    STA EVTConvert,X            ; A3DF
    RTS                         ; A3E2
HeldRight_4:
    LDA #$05                    ; A3E3
    STA EVTAction,X             ; A3E5
    LDA EVTConvert,X            ; A3E8
    AND #$8F                    ; A3EB
    ORA #$80                    ; A3ED
    STA EVTConvert,X            ; A3EF
    RTS                         ; A3F2
HeldLeft_4:
    RTS                         ; A3F3
HeldOther_4:
    RTS                         ; A3F4
SetObjectGravityCopy:
; Y acceleration $0B40-$0B60 of object X = $20 (same code as SetObjectGravity)
    LDA #$20                    ; A3F5
    STA ObjAccelYFrac,X         ; A3F7
    LDA #$00                    ; A3FA
    STA ObjAccelYLo,X           ; A3FC
    LDA #$00                    ; A3FF
    STA ObjAccelYHi,X           ; A401
    RTS                         ; A404
B097_A405:
; data region $12E405-$12E405 (unused): bank 097 $A405: first byte (low byte of the handler word $A410) of the action-10 record $A405 of object type 0, whose other bytes are noted as unused at $A406: the record is named only by entry 10 (word at $A027) of the action list $A013, and a type-0 object only gets actions 0, 1, 4, 5, 8, 9, $C and $D (the EVTAction stores are listed in the note at $A406), so EVTCVTFun never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $A405 anywhere else and no branch targets it (the same bytes at $CF62 and $F0D6 are the operand of a decoded STA $05 and the next opcode; the bytes $05,$A4 at $CFAC and $D020 in bank 09E are the operand of STA $05 followed by an LDY opcode); its only flag in the recordings is the discarded read after the RTS at $A404
    .addr B097_A410             ; A405
    .byte $10,$03,$00,$FB,$00,$00,$00,$01,$02
B097_A410:
    .byte $60
B097_A411:
    .addr B097_A41C             ; A411
    .byte $10,$03,$00,$FB,$00,$00,$00,$01,$02
B097_A41C:
    .byte $60
B097_A41D:
    .addr B097_A44F             ; A41D
    .byte $08,$02,$20,$00,$00,$00
B097_A425:
    .addr B097_A429             ; A425
    .addr B097_A431             ; A427
B097_A429:
    .addr B097_A42D             ; A429
; data region $12E42B-$12E42C (table): $A42B: entry 1 of the word table $A429 (entry 0 of $A425), read by LoadWordFromTable ($DF31) from UpdateHurtFallLeft ($B351) with index ObjFlags bit 6 (AND #$40 and six LSR at $B346-$B350: 0 or 1; the action handler $A44F tests the same bit at $A46F)
    .addr B097_A42F             ; A42B
B097_A42D:
    .byte $0E,$0F
B097_A42F:
; data region $12E42F-$12E430 (table): $A42F-$A430: the 2-frame animation list that $A42B points at; EVTActFun ($EA53) reads list[ObjAnimFrame], and ObjAnimFrame counts 0..ObjAnimFrames-1 ($EAA1-$EAAE) with ObjAnimFrames = 2 (from $A420, loaded at $B332)
    .byte $08,$09
B097_A431:
    .addr B097_A435             ; A431
; data region $12E433-$12E434 (table): $A433: entry 1 of the word table $A431 (entry 1 of $A425, AirSteering 1), read by LoadWordFromTable ($DF31) from UpdateHurtFallLeft ($B351) with index ObjFlags bit 6 (0 or 1)
    .addr B097_A437             ; A433
B097_A435:
    .byte $0B,$0B
B097_A437:
; data region $12E437-$12E438 (table): $A437-$A438: the 2-frame animation list that $A433 points at, read by EVTActFun ($EA53) with ObjAnimFrame 0-1 (ObjAnimFrames 2 from $A420)
    .byte $0A,$0A
B097_A439:
    .byte $08
B097_A43A:
    .byte $02
B097_A43B:
    .addr B097_A43F             ; A43B
    .addr B097_A447             ; A43D
B097_A43F:
    .addr B097_A443             ; A43F
; data region $12E441-$12E442 (table): $A441: entry 1 of the word table $A43F (entry 0 of $A43B), read by LoadWordFromTable ($DF31) from UpdateHurtFallLeft ($B31C) with index ObjFlags bit 6 (AND #$40 and six LSR at $B311-$B31B: 0 or 1)
    .addr B097_A445             ; A441
B097_A443:
    .byte $0E,$1F
B097_A445:
; data region $12E445-$12E446 (table): $A445-$A446: the 2-frame animation list that $A441 points at, read by EVTActFun ($EA53) with ObjAnimFrame 0-1 (ObjAnimFrames 2 from $A43A, loaded at $B2FD)
    .byte $08,$19
B097_A447:
    .addr B097_A44B             ; A447
    .addr B097_A44D             ; A449
B097_A44B:
    .byte $0B,$1B
B097_A44D:
    .byte $0A,$1A
B097_A44F:
    JSR CheckPlayerAtScreenTop  ; A44F
    BCC B097_A455               ; A452
    RTS                         ; A454
B097_A455:
    JSR HandlePlayerContact     ; A455
    BCC B097_A45B               ; A458
    RTS                         ; A45A
B097_A45B:
    JSR StopObjectX             ; A45B
    JSR SteerInFallLeft         ; A45E
    JSR UpdateHurtFallLeft      ; A461
    JSR CheckObjectHitsWall     ; A464
    JSR SetObjectGravity        ; A467
    JSR CheckObjectOnFloor      ; A46A
    BCC B097_A4B4               ; A46D
    LDA ObjFlags,X              ; A46F
    AND #$40                    ; A472
    CMP #$40                    ; A474
    BEQ B097_A496               ; A476
    LDA #$00                    ; A478
    STA EVTAction,X             ; A47A
    LDA EVTConvert,X            ; A47D
    AND #$8F                    ; A480
    ORA #$80                    ; A482
    STA EVTConvert,X            ; A484
    LDA ObjFlags,X              ; A487
    AND #$BF                    ; A48A
    STA ObjFlags,X              ; A48C
    JSR AddLife                 ; A48F
    JSR CheckBounceFloorLeft    ; A492
    RTS                         ; A495
B097_A496:
    LDA #$01                    ; A496
    STA EVTAction,X             ; A498
    LDA EVTConvert,X            ; A49B
    AND #$8F                    ; A49E
    ORA #$80                    ; A4A0
    STA EVTConvert,X            ; A4A2
    LDA ObjFlags,X              ; A4A5
    AND #$BF                    ; A4A8
    STA ObjFlags,X              ; A4AA
    JSR AddLife                 ; A4AD
    JSR CheckBounceFloorRight   ; A4B0
    RTS                         ; A4B3
B097_A4B4:
    JSR CapFallSpeed            ; A4B4
    JSR CheckPlayerAtScreenBottom; A4B7
    RTS                         ; A4BA
B097_A4BB:
; data region $12E4BB-$12E4BB (table): bank 097 $A4BB: low byte of the handler word $A4ED at +0 of action record $A4BB (object type 0, group 0, set 0, action 13: entry 13 of action list $A013), read by EVTCVTFun $E9A7 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A4BC at $E9AD; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A4ED runs), so this byte is really read; it is also the discarded read after the RTS at $A4BA, which is why its own flag proves nothing
    .addr B097_A4ED             ; A4BB
    .byte $08,$02,$20,$00,$00,$00
B097_A4C3:
    .addr B097_A4C7             ; A4C3
    .addr B097_A4CF             ; A4C5
B097_A4C7:
    .addr B097_A4CB             ; A4C7
; data region $12E4C9-$12E4CA (table): $A4C9: entry 1 of the word table $A4C7 (entry 0 of $A4C3), read by LoadWordFromTable ($DF31) from UpdateHurtFallRight ($B3DB) with index ObjFlags bit 6 (AND #$40 and six LSR at $B3D0-$B3DA: 0 or 1)
    .addr B097_A4CD             ; A4C9
B097_A4CB:
    .byte $08,$09
B097_A4CD:
; data region $12E4CD-$12E4CE (table): $A4CD-$A4CE: the 2-frame animation list that $A4C9 points at, read by EVTActFun ($EA53) with ObjAnimFrame 0-1 (ObjAnimFrames 2 from $A4BE, loaded at $B3BC)
    .byte $0E,$0F
B097_A4CF:
    .addr B097_A4D3             ; A4CF
; data region $12E4D1-$12E4D2 (table): $A4D1: entry 1 of the word table $A4CF (entry 1 of $A4C3, AirSteering 1), read by LoadWordFromTable ($DF31) from UpdateHurtFallRight ($B3DB) with index ObjFlags bit 6 (0 or 1)
    .addr B097_A4D5             ; A4D1
B097_A4D3:
    .byte $0A,$0A
B097_A4D5:
; data region $12E4D5-$12E4D6 (table): $A4D5-$A4D6: the 2-frame animation list that $A4D1 points at, read by EVTActFun ($EA53) with ObjAnimFrame 0-1 (ObjAnimFrames 2 from $A4BE)
    .byte $0B,$0B
B097_A4D7:
    .byte $08
B097_A4D8:
    .byte $02
B097_A4D9:
    .addr B097_A4DD             ; A4D9
    .addr B097_A4E5             ; A4DB
B097_A4DD:
    .addr B097_A4E1             ; A4DD
    .addr B097_A4E3             ; A4DF
B097_A4E1:
    .byte $08,$19
B097_A4E3:
    .byte $0E
; data region $12E4E4-$12E4E4 (table): $A4E4: second frame of the 2-frame animation list $A4E3 (entry 0 of $A4DD), read by EVTActFun ($EA53) with ObjAnimFrame 1 (ObjAnimFrames 2 from $A4D8, loaded at $B387)
    .byte $1F
B097_A4E5:
    .addr B097_A4E9             ; A4E5
    .addr B097_A4EB             ; A4E7
B097_A4E9:
    .byte $0A,$1A
B097_A4EB:
    .byte $0B,$1B
B097_A4ED:
    JSR CheckPlayerAtScreenTop  ; A4ED
    BCC B097_A4F3               ; A4F0
    RTS                         ; A4F2
B097_A4F3:
    JSR HandlePlayerContact     ; A4F3
    BCC B097_A4F9               ; A4F6
    RTS                         ; A4F8
B097_A4F9:
    JSR StopObjectX             ; A4F9
    JSR SteerInFallRight        ; A4FC
    JSR UpdateHurtFallRight     ; A4FF
    JSR CheckObjectHitsWall     ; A502
    JSR SetObjectGravity        ; A505
    JSR CheckObjectOnFloor      ; A508
    BCC B097_A552               ; A50B
    LDA ObjFlags,X              ; A50D
    AND #$40                    ; A510
    CMP #$40                    ; A512
    BEQ B097_A534               ; A514
    LDA #$01                    ; A516
    STA EVTAction,X             ; A518
    LDA EVTConvert,X            ; A51B
    AND #$8F                    ; A51E
    ORA #$80                    ; A520
    STA EVTConvert,X            ; A522
    LDA ObjFlags,X              ; A525
    AND #$BF                    ; A528
    STA ObjFlags,X              ; A52A
    JSR AddLife                 ; A52D
    JSR CheckBounceFloorRight   ; A530
    RTS                         ; A533
B097_A534:
    LDA #$00                    ; A534
    STA EVTAction,X             ; A536
    LDA EVTConvert,X            ; A539
    AND #$8F                    ; A53C
    ORA #$80                    ; A53E
    STA EVTConvert,X            ; A540
    LDA ObjFlags,X              ; A543
    AND #$BF                    ; A546
    STA ObjFlags,X              ; A548
    JSR AddLife                 ; A54B
    JSR CheckBounceFloorLeft    ; A54E
    RTS                         ; A551
B097_A552:
    JSR CapFallSpeed            ; A552
    JSR CheckPlayerAtScreenBottom; A555
    RTS                         ; A558
B097_A559:
; data region $12E559-$12E559 (unused): bank 097 $A559: first byte (low byte of the handler word $A564) of the action-14 record $A559 of object type 0, whose other bytes are noted as unused at $A55A: the record is named only by entry 14 (word at $A02F) of the action list $A013, and a type-0 object only gets actions 0, 1, 4, 5, 8, 9, $C and $D (the EVTAction stores are listed in the note at $A55A), so EVTCVTFun never reads it; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $A559 anywhere else and no branch targets it (the byte pair $59,$A5 at file $133CFD is in bank 099, which holds no code (graphics or data)); its only flag in the recordings is the discarded read after the RTS at $A558
    .addr B097_A564             ; A559
    .byte $10,$03,$40,$00,$00,$00,$03,$04,$05
B097_A564:
    .byte $60
B097_A565:
    .addr B097_A570             ; A565
    .byte $10,$03,$40,$00,$00,$00,$03,$04,$05
B097_A570:
    .byte $60
SteerRightInJump:
; Right held: X speed $0940/$0950/$0960 = +1, facing bit 6 of $08C0 set, air pose $056F = 1
    LDA PadHeld                 ; A571
    AND #$01                    ; A573
    BEQ B097_A593               ; A575
    LDA #$00                    ; A577
    STA ObjSpeedXFrac,X         ; A579
    LDA #$01                    ; A57C
    STA ObjSpeedXLo,X           ; A57E
    LDA #$00                    ; A581
    STA ObjSpeedXHi,X           ; A583
    LDA ObjFlags,X              ; A586
    ORA #$40                    ; A589
    STA ObjFlags,X              ; A58B
    LDA #$01                    ; A58E
    STA AirSteering             ; A590
B097_A593:
    RTS                         ; A593
SteerLeftInJump:
; Left held: X speed = -1, facing bit 6 of $08C0 cleared, air pose $056F = 1
    LDA PadHeld                 ; A594
    AND #$02                    ; A596
    BEQ B097_A5B6               ; A598
    LDA #$00                    ; A59A
    STA ObjSpeedXFrac,X         ; A59C
    LDA #$FF                    ; A59F
    STA ObjSpeedXLo,X           ; A5A1
    LDA #$FF                    ; A5A4
    STA ObjSpeedXHi,X           ; A5A6
    LDA ObjFlags,X              ; A5A9
    AND #$BF                    ; A5AC
    STA ObjFlags,X              ; A5AE
    LDA #$01                    ; A5B1
    STA AirSteering             ; A5B3
B097_A5B6:
    RTS                         ; A5B6
SteerRightInRightJump:
; frog action 9 (jump begun facing right): Right held: X speed $0940/$0950/$0960 = +1, facing bit 6 of $08C0 cleared, air pose $056F = 1
    LDA PadHeld                 ; A5B7
    AND #$01                    ; A5B9
    BEQ B097_A5D9               ; A5BB
    LDA #$00                    ; A5BD
    STA ObjSpeedXFrac,X         ; A5BF
    LDA #$01                    ; A5C2
    STA ObjSpeedXLo,X           ; A5C4
    LDA #$00                    ; A5C7
    STA ObjSpeedXHi,X           ; A5C9
    LDA ObjFlags,X              ; A5CC
; data region $12E5CF-$12E5D0 (code): bank 097 $A5CF-$A5D0: the instruction AND #$BF in the routine $A5B7-$A5D9 (LDA $36, AND #$01, BEQ $A5D9, LDA #$00, STA $0940,X, LDA #$01, STA $0950,X, LDA #$00, STA $0960,X, LDA $08C0,X, AND #$BF, STA $08C0,X, LDA #$01, STA $056F, RTS), reached in line from LDA $08C0,X at $A5CC; the routine is called by JSR $A5B7 at $A1B5 in the action-9 handler $A19E of object type 0 (record $A196, noted at $A196 as reachable: action 9 is set by CheckBounceFloorRight); the bytes on both sides are counted as copies of the twin routine $A571 (which has ORA #$40 at this place, the only difference); the routine did not run in the recordings and no recording touches these two bytes
    AND #$BF                    ; A5CF
    STA ObjFlags,X              ; A5D1
    LDA #$01                    ; A5D4
    STA AirSteering             ; A5D6
B097_A5D9:
    RTS                         ; A5D9
SteerLeftInRightJump:
; frog action 9: Left held: X speed = -1, facing bit 6 of $08C0 set, air pose $056F = 1
    LDA PadHeld                 ; A5DA
    AND #$02                    ; A5DC
    BEQ B097_A5FC               ; A5DE
    LDA #$00                    ; A5E0
    STA ObjSpeedXFrac,X         ; A5E2
    LDA #$FF                    ; A5E5
    STA ObjSpeedXLo,X           ; A5E7
    LDA #$FF                    ; A5EA
    STA ObjSpeedXHi,X           ; A5EC
    LDA ObjFlags,X              ; A5EF
; data region $12E5F2-$12E5FC (code): routine $A5DA (Left held: X speed -1, facing bit set, $056F = 1): ORA #$40 / STA $08C0,X / LDA #1 / STA $056F / RTS at $A5F2-$A5FC, decoding in line from $A5DA; called by JSR $A5DA at $A1B8 in the action-9 handler $A19E
    ORA #$40                    ; A5F2
    STA ObjFlags,X              ; A5F4
    LDA #$01                    ; A5F7
    STA AirSteering             ; A5F9
B097_A5FC:
    RTS                         ; A5FC
SteerInFallLeft:
; frog action $0C: Right/Left set the X speed to +1/-1 and the facing bit to that side, air pose $056F = 1; no direction: $056F = 0
    LDA PadHeld                 ; A5FD
    AND #$0F                    ; A5FF
    JSR JumpTableA              ; A601
    .word HeldNone_5            ; A604
    .word HeldRight_5           ; A606
    .word HeldLeft_5            ; A608
    .word HeldOther_5           ; A60A
    .word HeldOther_5           ; A60C
    .word HeldOther_5           ; A60E
    .word HeldOther_5           ; A610
    .word HeldOther_5           ; A612
    .word HeldOther_5           ; A614
    .word HeldOther_5           ; A616
    .word HeldOther_5           ; A618
; data region $12E61A-$12E623 (table): entries 11-15 of the JumpTableA table at $A604 (16 words, index PadHeld AND #$0F, so all 16 can be read; the entries for button combinations no recording held)
    .word HeldOther_5           ; A61A
    .word HeldOther_5           ; A61C
    .word HeldOther_5           ; A61E
    .word HeldOther_5           ; A620
    .word HeldOther_5           ; A622
HeldNone_5:
    LDA #$00                    ; A624
    STA AirSteering             ; A626
    RTS                         ; A629
HeldRight_5:
    LDA #$00                    ; A62A
    STA ObjSpeedXFrac,X         ; A62C
    LDA #$01                    ; A62F
    STA ObjSpeedXLo,X           ; A631
    LDA #$00                    ; A634
    STA ObjSpeedXHi,X           ; A636
    LDA ObjFlags,X              ; A639
    ORA #$40                    ; A63C
    STA ObjFlags,X              ; A63E
    LDA #$01                    ; A641
    STA AirSteering             ; A643
    RTS                         ; A646
HeldLeft_5:
    LDA #$00                    ; A647
    STA ObjSpeedXFrac,X         ; A649
    LDA #$FF                    ; A64C
    STA ObjSpeedXLo,X           ; A64E
    LDA #$FF                    ; A651
    STA ObjSpeedXHi,X           ; A653
    LDA ObjFlags,X              ; A656
    AND #$BF                    ; A659
    STA ObjFlags,X              ; A65B
    LDA #$01                    ; A65E
    STA AirSteering             ; A660
    RTS                         ; A663
HeldOther_5:
    LDA #$00                    ; A664
    STA AirSteering             ; A666
    RTS                         ; A669
SteerInFallRight:
; frog action $0D: as SteerInFallLeft with the facing bit set opposite to the direction
    LDA PadHeld                 ; A66A
    AND #$0F                    ; A66C
    JSR JumpTableA              ; A66E
    .word HeldNone_6            ; A671
    .word HeldRight_6           ; A673
    .word HeldLeft_6            ; A675
    .word HeldOther_6           ; A677
    .word HeldOther_6           ; A679
    .word HeldOther_6           ; A67B
    .word HeldOther_6           ; A67D
    .word HeldOther_6           ; A67F
    .word HeldOther_6           ; A681
    .word HeldOther_6           ; A683
    .word HeldOther_6           ; A685
; data region $12E687-$12E690 (table): entries 11-15 of the JumpTableA table at $A671 (16 words, index PadHeld AND #$0F, so all 16 can be read; the entries for button combinations no recording held)
    .word HeldOther_6           ; A687
    .word HeldOther_6           ; A689
    .word HeldOther_6           ; A68B
    .word HeldOther_6           ; A68D
    .word HeldOther_6           ; A68F
HeldNone_6:
    LDA #$00                    ; A691
    STA AirSteering             ; A693
    RTS                         ; A696
HeldRight_6:
    LDA #$00                    ; A697
    STA ObjSpeedXFrac,X         ; A699
    LDA #$01                    ; A69C
    STA ObjSpeedXLo,X           ; A69E
    LDA #$00                    ; A6A1
    STA ObjSpeedXHi,X           ; A6A3
    LDA ObjFlags,X              ; A6A6
    AND #$BF                    ; A6A9
    STA ObjFlags,X              ; A6AB
    LDA #$01                    ; A6AE
    STA AirSteering             ; A6B0
    RTS                         ; A6B3
HeldLeft_6:
    LDA #$00                    ; A6B4
    STA ObjSpeedXFrac,X         ; A6B6
    LDA #$FF                    ; A6B9
    STA ObjSpeedXLo,X           ; A6BB
    LDA #$FF                    ; A6BE
    STA ObjSpeedXHi,X           ; A6C0
    LDA ObjFlags,X              ; A6C3
    ORA #$40                    ; A6C6
    STA ObjFlags,X              ; A6C8
    LDA #$01                    ; A6CB
    STA AirSteering             ; A6CD
    RTS                         ; A6D0
HeldOther_6:
    LDA #$00                    ; A6D1
    STA AirSteering             ; A6D3
    RTS                         ; A6D6
CheckSolidFloorBelow:
; carry set if the collision attribute ($0E, GetCollisionAtPoint) under the hitbox bottom centre, left or right has bit 6 set
    LDA #$00                    ; A6D7
    JSR GetHitboxBottomPoint    ; A6D9
    JSR GetCollisionAtPoint     ; A6DC
    LDA $0E                     ; A6DF
    AND #$40                    ; A6E1
    BEQ B097_A6E7               ; A6E3
    SEC                         ; A6E5
    RTS                         ; A6E6
B097_A6E7:
    JSR GetHitboxBottomLeft     ; A6E7
    JSR GetCollisionAtPoint     ; A6EA
    LDA $0E                     ; A6ED
    AND #$40                    ; A6EF
    BEQ B097_A6F5               ; A6F1
    SEC                         ; A6F3
    RTS                         ; A6F4
B097_A6F5:
    JSR GetHitboxBottomRight    ; A6F5
    JSR GetCollisionAtPoint     ; A6F8
    LDA $0E                     ; A6FB
    AND #$40                    ; A6FD
    BEQ B097_A703               ; A6FF
    SEC                         ; A701
    RTS                         ; A702
B097_A703:
    CLC                         ; A703
    RTS                         ; A704
CheckBounceFloorLeft:
; if the attribute under the bottom centre, left or right has bit 7: SetBouncePoseByX, action 8 (jump), carry set
    LDA #$00                    ; A705
    JSR GetHitboxBottomPoint    ; A707
    JSR GetCollisionAtPoint     ; A70A
    LDA $0E                     ; A70D
    AND #$80                    ; A70F
    BEQ B097_A727               ; A711
    JSR SetBouncePoseByX        ; A713
    LDA #$08                    ; A716
    STA EVTAction,X             ; A718
    LDA EVTConvert,X            ; A71B
    AND #$8F                    ; A71E
    ORA #$80                    ; A720
    STA EVTConvert,X            ; A722
    SEC                         ; A725
    RTS                         ; A726
B097_A727:
    JSR GetHitboxBottomLeft     ; A727
    JSR GetCollisionAtPoint     ; A72A
    LDA $0E                     ; A72D
    AND #$80                    ; A72F
    BEQ B097_A747               ; A731
    JSR SetBouncePoseByX        ; A733
    LDA #$08                    ; A736
    STA EVTAction,X             ; A738
    LDA EVTConvert,X            ; A73B
    AND #$8F                    ; A73E
    ORA #$80                    ; A740
    STA EVTConvert,X            ; A742
    SEC                         ; A745
    RTS                         ; A746
B097_A747:
    JSR GetHitboxBottomRight    ; A747
    JSR GetCollisionAtPoint     ; A74A
    LDA $0E                     ; A74D
    AND #$80                    ; A74F
    BEQ B097_A767               ; A751
    JSR SetBouncePoseByX        ; A753
    LDA #$08                    ; A756
    STA EVTAction,X             ; A758
    LDA EVTConvert,X            ; A75B
    AND #$8F                    ; A75E
    ORA #$80                    ; A760
    STA EVTConvert,X            ; A762
    SEC                         ; A765
    RTS                         ; A766
B097_A767:
    CLC                         ; A767
    RTS                         ; A768
CheckBounceFloorRight:
; as CheckBounceFloorLeft with action 9
    LDA #$00                    ; A769
    JSR GetHitboxBottomPoint    ; A76B
    JSR GetCollisionAtPoint     ; A76E
    LDA $0E                     ; A771
    AND #$80                    ; A773
    BEQ B097_A78B               ; A775
    JSR SetBouncePoseByX        ; A777
    LDA #$09                    ; A77A
    STA EVTAction,X             ; A77C
    LDA EVTConvert,X            ; A77F
    AND #$8F                    ; A782
    ORA #$80                    ; A784
    STA EVTConvert,X            ; A786
    SEC                         ; A789
    RTS                         ; A78A
B097_A78B:
    JSR GetHitboxBottomLeft     ; A78B
    JSR GetCollisionAtPoint     ; A78E
    LDA $0E                     ; A791
    AND #$80                    ; A793
    BEQ B097_A7AB               ; A795
    JSR SetBouncePoseByX        ; A797
    LDA #$09                    ; A79A
    STA EVTAction,X             ; A79C
    LDA EVTConvert,X            ; A79F
    AND #$8F                    ; A7A2
    ORA #$80                    ; A7A4
    STA EVTConvert,X            ; A7A6
    SEC                         ; A7A9
    RTS                         ; A7AA
B097_A7AB:
    JSR GetHitboxBottomRight    ; A7AB
    JSR GetCollisionAtPoint     ; A7AE
    LDA $0E                     ; A7B1
    AND #$80                    ; A7B3
    BEQ B097_A7CB               ; A7B5
    JSR SetBouncePoseByX        ; A7B7
    LDA #$09                    ; A7BA
    STA EVTAction,X             ; A7BC
    LDA EVTConvert,X            ; A7BF
    AND #$8F                    ; A7C2
    ORA #$80                    ; A7C4
    STA EVTConvert,X            ; A7C6
    SEC                         ; A7C9
    RTS                         ; A7CA
B097_A7CB:
    CLC                         ; A7CB
    RTS                         ; A7CC
SetBouncePoseByX:
; frog X below $48, $90 or $D8: sound $10 ($0CDF), air pose $056F = 0, 2 or 1, $0570 = 0; nothing at X $D8 and up
    LDA EVTXPosiL,X             ; A7CD
    CMP #$48                    ; A7D0
    BCC B097_A7DD               ; A7D2
    CMP #$90                    ; A7D4
    BCC B097_A7ED               ; A7D6
    CMP #$D8                    ; A7D8
    BCC B097_A7FD               ; A7DA
    RTS                         ; A7DC
B097_A7DD:
    LDA #$10                    ; A7DD
    STA SndRequest              ; A7DF
    LDA #$00                    ; A7E2
    STA AirSteering             ; A7E4
    LDA #$00                    ; A7E7
    STA Unused0570              ; A7E9
    RTS                         ; A7EC
B097_A7ED:
    LDA #$10                    ; A7ED
    STA SndRequest              ; A7EF
    LDA #$02                    ; A7F2
    STA AirSteering             ; A7F4
    LDA #$00                    ; A7F7
    STA Unused0570              ; A7F9
    RTS                         ; A7FC
B097_A7FD:
    LDA #$10                    ; A7FD
    STA SndRequest              ; A7FF
    LDA #$01                    ; A802
    STA AirSteering             ; A804
    LDA #$00                    ; A807
    STA Unused0570              ; A809
    RTS                         ; A80C
B097_A80D:
    CLC                         ; A80D
    RTS                         ; A80E
HandlePlayerContact:
; if the hit flag ($09E0,X bit 6) is set, dispatches on the partner's type ($09D0 & $0F) through a 12-entry table; carry clear = no effect
    LDA ObjHitBy,X              ; A80F
    AND #$40                    ; A812
    BEQ B097_A80D               ; A814
    LDA ObjHitBy,X              ; A816
    AND #$3F                    ; A819
    TAY                         ; A81B
    LDA ObjHitClass,Y           ; A81C
    AND #$0F                    ; A81F
    JSR JumpTableA              ; A821
; data region $12E824-$12E829 (table): entries 0-2 of the JumpTableA table at $A824 in HandlePlayerContact, indexed by ObjHitClass of the touched object AND #$0F; 12 words up to the code at $A83C
    .word IgnoreContact         ; A824
    .word IgnoreContact         ; A826
    .word IgnoreContact         ; A828
    .word ContactType3          ; A82A
    .word ContactType4          ; A82C
    .word ContactType5          ; A82E
    .word ContactType6          ; A830
; data region $12E832-$12E83B (table): entries 7-11 of the JumpTableA table at $A824 in HandlePlayerContact, indexed by ObjHitClass of the touched object AND #$0F; 12 words up to the code at $A83C
    .word ContactType7          ; A832
    .word IgnoreContactType8    ; A834
    .word IgnoreContactType9    ; A836
    .word IgnoreContactType10   ; A838
    .word IgnoreContactType11   ; A83A
IgnoreContact:
; types 0-2 of HandlePlayerContact: CLC
    CLC                         ; A83C
    RTS                         ; A83D
ContactType3:
; HandlePlayerContact for type 3: in actions 8/9/$C/$D, AddLife, sound $14, the partner gets action 1 and the frog jumps again (action 8 or 9), carry set
    LDA EVTAction,X             ; A83E
    JSR JumpTableA              ; A841
; data region $12E844-$12E853 (table): entries 0-7 of the JumpTableA table at $A844 (ContactType3), indexed by the frog's EVTAction (14 words for actions 0-$D up to the code at $A860)
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A844
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A846
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A848
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A84A
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A84C
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A84E
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A850
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A852
    .word ObjAction8_C          ; A854
    .word ObjAction9_D          ; A856
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A858
    .word ObjAction0_1_2_3_4_5_6_7_A_B; A85A
    .word ObjAction8_C          ; A85C
; data region $12E85E-$12E85F (table): entry $D of the JumpTableA table at $A844 (ContactType3), indexed by the frog's EVTAction
    .word ObjAction9_D          ; A85E
ObjAction0_1_2_3_4_5_6_7_A_B:
    CLC                         ; A860
    RTS                         ; A861
ObjAction8_C:
    JSR AddLife                 ; A862
    LDA #$14                    ; A865
    STA SndRequest              ; A867
    LDA ObjHitBy,X              ; A86A
    AND #$3F                    ; A86D
    TAY                         ; A86F
    LDA #$01                    ; A870
    STA EVTAction,Y             ; A872
    LDA EVTConvert,Y            ; A875
    AND #$8F                    ; A878
    ORA #$80                    ; A87A
    STA EVTConvert,Y            ; A87C
    LDA #$08                    ; A87F
    STA EVTAction,X             ; A881
    LDA EVTConvert,X            ; A884
    AND #$8F                    ; A887
    ORA #$80                    ; A889
    STA EVTConvert,X            ; A88B
    SEC                         ; A88E
    RTS                         ; A88F
ObjAction9_D:
    JSR AddLife                 ; A890
    LDA #$14                    ; A893
    STA SndRequest              ; A895
    LDA ObjHitBy,X              ; A898
    AND #$3F                    ; A89B
    TAY                         ; A89D
    LDA #$01                    ; A89E
    STA EVTAction,Y             ; A8A0
    LDA EVTConvert,Y            ; A8A3
    AND #$8F                    ; A8A6
    ORA #$80                    ; A8A8
    STA EVTConvert,Y            ; A8AA
    LDA #$09                    ; A8AD
    STA EVTAction,X             ; A8AF
    LDA EVTConvert,X            ; A8B2
    AND #$8F                    ; A8B5
    ORA #$80                    ; A8B7
    STA EVTConvert,X            ; A8B9
    SEC                         ; A8BC
    RTS                         ; A8BD
ContactType4:
; type 4: standing sets the frog's X speed to -1, walking to -1.5 / +0.5; landing (actions 8/9/$C/$D): AddLife, StopObjectY, Y aligned down to a multiple of 8, stand by the facing bit
    LDA EVTAction,X             ; A8BE
    JSR JumpTableA              ; A8C1
; data region $12E8C4-$12E8DF (table): JumpTableA table at $A8C4 (ContactType4), 14 words for EVTAction 0-$D up to the code at $A8E0
    .word ObjAction0_1          ; A8C4
    .word ObjAction0_1          ; A8C6
    .word ObjAction2_3_6_7_A_B  ; A8C8
    .word ObjAction2_3_6_7_A_B  ; A8CA
    .word ObjAction4            ; A8CC
    .word ObjAction5            ; A8CE
    .word ObjAction2_3_6_7_A_B  ; A8D0
    .word ObjAction2_3_6_7_A_B  ; A8D2
    .word ObjAction8_C_2        ; A8D4
    .word ObjAction9_D_2        ; A8D6
    .word ObjAction2_3_6_7_A_B  ; A8D8
    .word ObjAction2_3_6_7_A_B  ; A8DA
    .word ObjAction8_C_2        ; A8DC
    .word ObjAction9_D_2        ; A8DE
ObjAction0_1:
    LDA #$00                    ; A8E0
    STA ObjSpeedXFrac,X         ; A8E2
    LDA #$FF                    ; A8E5
    STA ObjSpeedXLo,X           ; A8E7
    LDA #$FF                    ; A8EA
    STA ObjSpeedXHi,X           ; A8EC
    CLC                         ; A8EF
    RTS                         ; A8F0
ObjAction2_3_6_7_A_B:
    CLC                         ; A8F1
    RTS                         ; A8F2
ObjAction4:
    LDA #$80                    ; A8F3
    STA ObjSpeedXFrac,X         ; A8F5
    LDA #$FE                    ; A8F8
    STA ObjSpeedXLo,X           ; A8FA
    LDA #$FF                    ; A8FD
    STA ObjSpeedXHi,X           ; A8FF
    CLC                         ; A902
    RTS                         ; A903
ObjAction5:
    LDA #$80                    ; A904
    STA ObjSpeedXFrac,X         ; A906
    LDA #$00                    ; A909
    STA ObjSpeedXLo,X           ; A90B
    LDA #$00                    ; A90E
    STA ObjSpeedXHi,X           ; A910
    CLC                         ; A913
    RTS                         ; A914
ObjAction8_C_2:
    JSR AddLife                 ; A915
    JSR StopObjectY             ; A918
    JSR ClearObjectAccelY       ; A91B
    LDA EVTYPosiL,X             ; A91E
    AND #$F8                    ; A921
    STA EVTYPosiL,X             ; A923
    LDA ObjFlags,X              ; A926
    AND #$40                    ; A929
    CMP #$40                    ; A92B
    BEQ B097_A948               ; A92D
    LDA #$00                    ; A92F
    STA EVTAction,X             ; A931
    LDA EVTConvert,X            ; A934
    AND #$8F                    ; A937
    ORA #$80                    ; A939
    STA EVTConvert,X            ; A93B
    LDA ObjFlags,X              ; A93E
    AND #$BF                    ; A941
    STA ObjFlags,X              ; A943
    SEC                         ; A946
    RTS                         ; A947
B097_A948:
    LDA #$01                    ; A948
    STA EVTAction,X             ; A94A
    LDA EVTConvert,X            ; A94D
    AND #$8F                    ; A950
    ORA #$80                    ; A952
    STA EVTConvert,X            ; A954
    LDA ObjFlags,X              ; A957
    AND #$BF                    ; A95A
    STA ObjFlags,X              ; A95C
    SEC                         ; A95F
    RTS                         ; A960
ObjAction9_D_2:
    JSR AddLife                 ; A961
    JSR StopObjectY             ; A964
    JSR ClearObjectAccelY       ; A967
    LDA EVTYPosiL,X             ; A96A
    AND #$F8                    ; A96D
    STA EVTYPosiL,X             ; A96F
    LDA ObjFlags,X              ; A972
    AND #$40                    ; A975
    CMP #$40                    ; A977
    BEQ B097_A994               ; A979
    LDA #$01                    ; A97B
    STA EVTAction,X             ; A97D
    LDA EVTConvert,X            ; A980
    AND #$8F                    ; A983
    ORA #$80                    ; A985
    STA EVTConvert,X            ; A987
    LDA ObjFlags,X              ; A98A
    AND #$BF                    ; A98D
    STA ObjFlags,X              ; A98F
    SEC                         ; A992
    RTS                         ; A993
B097_A994:
    LDA #$00                    ; A994
    STA EVTAction,X             ; A996
    LDA EVTConvert,X            ; A999
    AND #$8F                    ; A99C
    ORA #$80                    ; A99E
    STA EVTConvert,X            ; A9A0
    LDA ObjFlags,X              ; A9A3
    AND #$BF                    ; A9A6
    STA ObjFlags,X              ; A9A8
    SEC                         ; A9AB
    RTS                         ; A9AC
ContactType5:
; type 5: landing (actions 8/9/$C/$D): sound $10, StartHurtTimer, StopObjectY, HurtPlayer
    LDA EVTAction,X             ; A9AD
    JSR JumpTableA              ; A9B0
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9B3
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9B5
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9B7
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9B9
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9BB
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9BD
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9BF
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9C1
    .word ObjAction8_C_3        ; A9C3
    .word ObjAction9_D_3        ; A9C5
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9C7
    .word ObjAction0_1_2_3_4_5_6_7_A_B_2; A9C9
    .word ObjAction8_C_3        ; A9CB
    .word ObjAction9_D_3        ; A9CD
ObjAction0_1_2_3_4_5_6_7_A_B_2:
    CLC                         ; A9CF
    RTS                         ; A9D0
ObjAction8_C_3:
    LDA #$10                    ; A9D1
    STA SndRequest              ; A9D3
    LDA #$01                    ; A9D6
    STA HurtActive              ; A9D8
    JSR StartHurtTimer          ; A9DB
    JSR StopObjectY             ; A9DE
    JSR ClearObjectAccelY       ; A9E1
    LDA EVTYPosiL,X             ; A9E4
    AND #$F8                    ; A9E7
    STA EVTYPosiL,X             ; A9E9
    LDA ObjFlags,X              ; A9EC
    AND #$40                    ; A9EF
    CMP #$40                    ; A9F1
    BEQ B097_AA11               ; A9F3
    LDA #$00                    ; A9F5
    STA EVTAction,X             ; A9F7
    LDA EVTConvert,X            ; A9FA
    AND #$8F                    ; A9FD
    ORA #$80                    ; A9FF
    STA EVTConvert,X            ; AA01
    LDA ObjFlags,X              ; AA04
    AND #$BF                    ; AA07
    STA ObjFlags,X              ; AA09
    JSR HurtPlayer              ; AA0C
    SEC                         ; AA0F
    RTS                         ; AA10
B097_AA11:
    LDA #$01                    ; AA11
    STA EVTAction,X             ; AA13
    LDA EVTConvert,X            ; AA16
    AND #$8F                    ; AA19
    ORA #$80                    ; AA1B
    STA EVTConvert,X            ; AA1D
    LDA ObjFlags,X              ; AA20
    AND #$BF                    ; AA23
    STA ObjFlags,X              ; AA25
    JSR HurtPlayer              ; AA28
    SEC                         ; AA2B
    RTS                         ; AA2C
ObjAction9_D_3:
    LDA #$10                    ; AA2D
    STA SndRequest              ; AA2F
    LDA #$01                    ; AA32
    STA HurtActive              ; AA34
    JSR StartHurtTimer          ; AA37
    JSR StopObjectY             ; AA3A
    JSR ClearObjectAccelY       ; AA3D
    LDA EVTYPosiL,X             ; AA40
    AND #$F8                    ; AA43
    STA EVTYPosiL,X             ; AA45
    LDA ObjFlags,X              ; AA48
    AND #$40                    ; AA4B
    CMP #$40                    ; AA4D
    BEQ B097_AA6D               ; AA4F
    LDA #$01                    ; AA51
    STA EVTAction,X             ; AA53
    LDA EVTConvert,X            ; AA56
    AND #$8F                    ; AA59
    ORA #$80                    ; AA5B
    STA EVTConvert,X            ; AA5D
    LDA ObjFlags,X              ; AA60
    AND #$BF                    ; AA63
    STA ObjFlags,X              ; AA65
    JSR HurtPlayer              ; AA68
    SEC                         ; AA6B
    RTS                         ; AA6C
B097_AA6D:
    LDA #$00                    ; AA6D
    STA EVTAction,X             ; AA6F
    LDA EVTConvert,X            ; AA72
    AND #$8F                    ; AA75
    ORA #$80                    ; AA77
    STA EVTConvert,X            ; AA79
    LDA ObjFlags,X              ; AA7C
    AND #$BF                    ; AA7F
    STA ObjFlags,X              ; AA81
    JSR HurtPlayer              ; AA84
    SEC                         ; AA87
    RTS                         ; AA88
ContactType6:
; type 6: standing sets the frog's X speed to +1, walking to -0.5 / +1.5; landing: AddLife, StopObjectY, Y aligned down to a multiple of 8, stand by the facing bit
    LDA EVTAction,X             ; AA89
    JSR JumpTableA              ; AA8C
    .word ObjAction0_1_2        ; AA8F
    .word ObjAction0_1_2        ; AA91
    .word ObjAction2_3_6_7_A_B_2; AA93
    .word ObjAction2_3_6_7_A_B_2; AA95
    .word ObjAction4_2          ; AA97
    .word ObjAction5_2          ; AA99
    .word ObjAction2_3_6_7_A_B_2; AA9B
    .word ObjAction2_3_6_7_A_B_2; AA9D
    .word ObjAction8_C_4        ; AA9F
    .word ObjAction9_D_4        ; AAA1
    .word ObjAction2_3_6_7_A_B_2; AAA3
    .word ObjAction2_3_6_7_A_B_2; AAA5
    .word ObjAction8_C_4        ; AAA7
    .word ObjAction9_D_4        ; AAA9
ObjAction0_1_2:
    LDA #$00                    ; AAAB
    STA ObjSpeedXFrac,X         ; AAAD
    LDA #$01                    ; AAB0
    STA ObjSpeedXLo,X           ; AAB2
    LDA #$00                    ; AAB5
    STA ObjSpeedXHi,X           ; AAB7
    CLC                         ; AABA
    RTS                         ; AABB
ObjAction2_3_6_7_A_B_2:
    CLC                         ; AABC
    RTS                         ; AABD
ObjAction4_2:
    LDA #$80                    ; AABE
    STA ObjSpeedXFrac,X         ; AAC0
    LDA #$FF                    ; AAC3
    STA ObjSpeedXLo,X           ; AAC5
    LDA #$FF                    ; AAC8
    STA ObjSpeedXHi,X           ; AACA
    CLC                         ; AACD
    RTS                         ; AACE
ObjAction5_2:
    LDA #$80                    ; AACF
    STA ObjSpeedXFrac,X         ; AAD1
    LDA #$01                    ; AAD4
    STA ObjSpeedXLo,X           ; AAD6
    LDA #$00                    ; AAD9
    STA ObjSpeedXHi,X           ; AADB
    CLC                         ; AADE
    RTS                         ; AADF
ObjAction8_C_4:
    JSR AddLife                 ; AAE0
    JSR StopObjectY             ; AAE3
    JSR ClearObjectAccelY       ; AAE6
    LDA EVTYPosiL,X             ; AAE9
    AND #$F8                    ; AAEC
    STA EVTYPosiL,X             ; AAEE
    LDA ObjFlags,X              ; AAF1
    AND #$40                    ; AAF4
    CMP #$40                    ; AAF6
    BEQ B097_AB13               ; AAF8
    LDA #$00                    ; AAFA
    STA EVTAction,X             ; AAFC
    LDA EVTConvert,X            ; AAFF
    AND #$8F                    ; AB02
    ORA #$80                    ; AB04
    STA EVTConvert,X            ; AB06
    LDA ObjFlags,X              ; AB09
    AND #$BF                    ; AB0C
    STA ObjFlags,X              ; AB0E
    SEC                         ; AB11
    RTS                         ; AB12
B097_AB13:
    LDA #$01                    ; AB13
    STA EVTAction,X             ; AB15
    LDA EVTConvert,X            ; AB18
    AND #$8F                    ; AB1B
    ORA #$80                    ; AB1D
    STA EVTConvert,X            ; AB1F
    LDA ObjFlags,X              ; AB22
    AND #$BF                    ; AB25
    STA ObjFlags,X              ; AB27
    SEC                         ; AB2A
    RTS                         ; AB2B
ObjAction9_D_4:
    JSR AddLife                 ; AB2C
    JSR StopObjectY             ; AB2F
    JSR ClearObjectAccelY       ; AB32
    LDA EVTYPosiL,X             ; AB35
    AND #$F8                    ; AB38
    STA EVTYPosiL,X             ; AB3A
    LDA ObjFlags,X              ; AB3D
    AND #$40                    ; AB40
    CMP #$40                    ; AB42
    BEQ B097_AB5F               ; AB44
    LDA #$01                    ; AB46
    STA EVTAction,X             ; AB48
    LDA EVTConvert,X            ; AB4B
    AND #$8F                    ; AB4E
    ORA #$80                    ; AB50
    STA EVTConvert,X            ; AB52
    LDA ObjFlags,X              ; AB55
    AND #$BF                    ; AB58
    STA ObjFlags,X              ; AB5A
    SEC                         ; AB5D
    RTS                         ; AB5E
B097_AB5F:
    LDA #$00                    ; AB5F
    STA EVTAction,X             ; AB61
    LDA EVTConvert,X            ; AB64
    AND #$8F                    ; AB67
    ORA #$80                    ; AB69
    STA EVTConvert,X            ; AB6B
    LDA ObjFlags,X              ; AB6E
    AND #$BF                    ; AB71
    STA ObjFlags,X              ; AB73
    SEC                         ; AB76
    RTS                         ; AB77
ContactType7:
; type 7: landing (actions 8/9/$C/$D): AddLife, sound $17, the partner gets action 1, StopObjectY, Y aligned down to a multiple of 8, stand by the facing bit
    LDA EVTAction,X             ; AB78
    JSR JumpTableA              ; AB7B
; data region $12EB7E-$12EB99 (table): JumpTableA table at $AB7E (ContactType7), 14 words for EVTAction 0-$D up to the code at $AB9A
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB7E
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB80
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB82
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB84
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB86
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB88
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB8A
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB8C
    .word ObjAction8_C_5        ; AB8E
    .word ObjAction9_D_5        ; AB90
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB92
    .word ObjAction0_1_2_3_4_5_6_7_A_B_3; AB94
    .word ObjAction8_C_5        ; AB96
    .word ObjAction9_D_5        ; AB98
ObjAction0_1_2_3_4_5_6_7_A_B_3:
    CLC                         ; AB9A
    RTS                         ; AB9B
ObjAction8_C_5:
    JSR AddLife                 ; AB9C
    LDA #$17                    ; AB9F
    STA SndRequest              ; ABA1
    LDA ObjHitBy,X              ; ABA4
    AND #$3F                    ; ABA7
    TAY                         ; ABA9
    LDA #$01                    ; ABAA
    STA EVTAction,Y             ; ABAC
    LDA EVTConvert,Y            ; ABAF
    AND #$8F                    ; ABB2
    ORA #$80                    ; ABB4
    STA EVTConvert,Y            ; ABB6
    JSR StopObjectY             ; ABB9
    JSR ClearObjectAccelY       ; ABBC
    LDA EVTYPosiL,X             ; ABBF
    AND #$F8                    ; ABC2
    STA EVTYPosiL,X             ; ABC4
    LDA ObjFlags,X              ; ABC7
    AND #$40                    ; ABCA
    CMP #$40                    ; ABCC
    BEQ B097_ABE9               ; ABCE
    LDA #$00                    ; ABD0
    STA EVTAction,X             ; ABD2
    LDA EVTConvert,X            ; ABD5
    AND #$8F                    ; ABD8
    ORA #$80                    ; ABDA
    STA EVTConvert,X            ; ABDC
    LDA ObjFlags,X              ; ABDF
    AND #$BF                    ; ABE2
    STA ObjFlags,X              ; ABE4
    SEC                         ; ABE7
    RTS                         ; ABE8
B097_ABE9:
    LDA #$01                    ; ABE9
    STA EVTAction,X             ; ABEB
    LDA EVTConvert,X            ; ABEE
    AND #$8F                    ; ABF1
    ORA #$80                    ; ABF3
    STA EVTConvert,X            ; ABF5
    LDA ObjFlags,X              ; ABF8
    AND #$BF                    ; ABFB
    STA ObjFlags,X              ; ABFD
    SEC                         ; AC00
    RTS                         ; AC01
ObjAction9_D_5:
    JSR AddLife                 ; AC02
    LDA #$17                    ; AC05
    STA SndRequest              ; AC07
    LDA ObjHitBy,X              ; AC0A
    AND #$3F                    ; AC0D
    TAY                         ; AC0F
    LDA #$01                    ; AC10
    STA EVTAction,Y             ; AC12
    LDA EVTConvert,Y            ; AC15
    AND #$8F                    ; AC18
    ORA #$80                    ; AC1A
    STA EVTConvert,Y            ; AC1C
    JSR StopObjectY             ; AC1F
    JSR ClearObjectAccelY       ; AC22
    LDA EVTYPosiL,X             ; AC25
    AND #$F8                    ; AC28
    STA EVTYPosiL,X             ; AC2A
    LDA ObjFlags,X              ; AC2D
    AND #$40                    ; AC30
    CMP #$40                    ; AC32
    BEQ B097_AC4F               ; AC34
    LDA #$01                    ; AC36
    STA EVTAction,X             ; AC38
    LDA EVTConvert,X            ; AC3B
    AND #$8F                    ; AC3E
    ORA #$80                    ; AC40
    STA EVTConvert,X            ; AC42
    LDA ObjFlags,X              ; AC45
    AND #$BF                    ; AC48
    STA ObjFlags,X              ; AC4A
    SEC                         ; AC4D
    RTS                         ; AC4E
B097_AC4F:
    LDA #$00                    ; AC4F
    STA EVTAction,X             ; AC51
    LDA EVTConvert,X            ; AC54
    AND #$8F                    ; AC57
    ORA #$80                    ; AC59
    STA EVTConvert,X            ; AC5B
    LDA ObjFlags,X              ; AC5E
    AND #$BF                    ; AC61
    STA ObjFlags,X              ; AC63
    SEC                         ; AC66
    RTS                         ; AC67
IgnoreContactType8:
; CLC
    CLC                         ; AC68
    RTS                         ; AC69
IgnoreContactType9:
; CLC
    CLC                         ; AC6A
    RTS                         ; AC6B
IgnoreContactType10:
; CLC
    CLC                         ; AC6C
    RTS                         ; AC6D
IgnoreContactType11:
; CLC
    CLC                         ; AC6E
    RTS                         ; AC6F
; data region $12EC70-$12ECEC (unused): code: nine routines $AC70-$ACEC that nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F): $AC70 increments $0570, $AC7A takes 1 from $0577 and $057B (SBC #$01), $AC8D compares the X of the touched object with this one into $0572, $ACA1 (the second exit of $AC8D, not a routine of its own) clears $0572, $ACA7 sets $0573/$0574 = $01E0, $ACB2 decrements $0570 down to 0, $ACC3 clears $0570, and $ACC9/$ACD5/$ACE1 call ClearLayerIncrement ($ADDD), set the hundreds increment $058E to 1/3/5 and call AddToLayerCount ($ACED): bonuses of 100, 300 and 500 layers; each ends in RTS
    .byte $AD,$70,$05,$18,$69,$01,$8D,$70,$05,$60,$AD,$77,$05,$38,$E9,$01
    .byte $8D,$77,$05,$AD,$7B,$05,$38,$E9,$01,$8D,$7B,$05,$60,$BD,$E0,$09
    .byte $29,$3F,$A8,$BD,$70,$08,$D9,$70,$08,$B0,$06,$A9,$01,$8D,$72,$05
    .byte $60,$A9,$00,$8D,$72,$05,$60,$A9,$E0,$8D,$73,$05,$A9,$01,$8D,$74
    .byte $05,$60,$AD,$70,$05,$C9,$00,$F0,$09,$AD,$70,$05,$38,$E9,$01,$8D
    .byte $70,$05,$60,$A9,$00,$8D,$70,$05,$60,$20,$DD,$AD,$A9,$01,$8D,$8E
    .byte $05,$20,$ED,$AC,$60,$20,$DD,$AD,$A9,$03,$8D,$8E,$05,$20,$ED,$AC
    .byte $60,$20,$DD,$AD,$A9,$05,$8D,$8E,$05,$20,$ED,$AC,$60
AddToLayerCount:
; runs the six digit adders $AD00-$ADB9 (increment digits $058C-$0591 into the layer digits)
    JSR AddLayerDigit0          ; ACED
    JSR AddLayerDigit1          ; ACF0
    JSR AddLayerDigit2          ; ACF3
    JSR AddLayerDigit3          ; ACF6
    JSR AddLayerDigit4          ; ACF9
    JSR AddLayerDigit5          ; ACFC
    RTS                         ; ACFF
AddLayerDigit0:
; layer digit $057F += increment $058C; at 10 or more: -10, carry $058B = 1 and the scroll speed step $059E + 1 (SetAutoScrollSpeed)
    LDA LayerDigits             ; AD00
    CLC                         ; AD03
    ADC LayerIncrement          ; AD04
    CMP #$0A                    ; AD07
    BCS B097_AD14               ; AD09
    STA LayerDigits             ; AD0B
    LDA #$00                    ; AD0E
    STA LayerCarry              ; AD10
    RTS                         ; AD13
B097_AD14:
    SEC                         ; AD14
    SBC #$0A                    ; AD15
    STA LayerDigits             ; AD17
    LDA #$01                    ; AD1A
    STA LayerCarry              ; AD1C
    LDA ScrollSpeedStep         ; AD1F
    CLC                         ; AD22
    ADC #$01                    ; AD23
    STA ScrollSpeedStep         ; AD25
    RTS                         ; AD28
AddLayerDigit1:
; layer digit $0580 += $058D + carry $058B, decimal carry back in $058B
    LDA LayerDigits+1           ; AD29
    CLC                         ; AD2C
    ADC LayerIncrement+1        ; AD2D
    CLC                         ; AD30
    ADC LayerCarry              ; AD31
    CMP #$0A                    ; AD34
    BCS B097_AD41               ; AD36
    STA LayerDigits+1           ; AD38
    LDA #$00                    ; AD3B
    STA LayerCarry              ; AD3D
    RTS                         ; AD40
B097_AD41:
    SEC                         ; AD41
    SBC #$0A                    ; AD42
    STA LayerDigits+1           ; AD44
    LDA #$01                    ; AD47
    STA LayerCarry              ; AD49
    RTS                         ; AD4C
AddLayerDigit2:
; layer digit $0581 += $058E + carry $058B
    LDA LayerDigits+2           ; AD4D
    CLC                         ; AD50
    ADC LayerIncrement+2        ; AD51
    CLC                         ; AD54
    ADC LayerCarry              ; AD55
    CMP #$0A                    ; AD58
    BCS B097_AD65               ; AD5A
    STA LayerDigits+2           ; AD5C
    LDA #$00                    ; AD5F
    STA LayerCarry              ; AD61
    RTS                         ; AD64
B097_AD65:
    SEC                         ; AD65
    SBC #$0A                    ; AD66
    STA LayerDigits+2           ; AD68
    LDA #$01                    ; AD6B
    STA LayerCarry              ; AD6D
    RTS                         ; AD70
AddLayerDigit3:
; layer digit $0582 += $058F + carry $058B
    LDA LayerDigits+3           ; AD71
    CLC                         ; AD74
    ADC LayerIncrement+3        ; AD75
    CLC                         ; AD78
    ADC LayerCarry              ; AD79
    CMP #$0A                    ; AD7C
    BCS B097_AD89               ; AD7E
    STA LayerDigits+3           ; AD80
    LDA #$00                    ; AD83
    STA LayerCarry              ; AD85
    RTS                         ; AD88
B097_AD89:
    SEC                         ; AD89
    SBC #$0A                    ; AD8A
    STA LayerDigits+3           ; AD8C
    LDA #$01                    ; AD8F
    STA LayerCarry              ; AD91
    RTS                         ; AD94
AddLayerDigit4:
; layer digit $0583 += $0590 + carry $058B
    LDA LayerDigits+4           ; AD95
    CLC                         ; AD98
    ADC LayerIncrement+4        ; AD99
    CLC                         ; AD9C
    ADC LayerCarry              ; AD9D
    CMP #$0A                    ; ADA0
    BCS B097_ADAD               ; ADA2
    STA LayerDigits+4           ; ADA4
    LDA #$00                    ; ADA7
    STA LayerCarry              ; ADA9
    RTS                         ; ADAC
B097_ADAD:
    SEC                         ; ADAD
    SBC #$0A                    ; ADAE
    STA LayerDigits+4           ; ADB0
    LDA #$01                    ; ADB3
    STA LayerCarry              ; ADB5
    RTS                         ; ADB8
AddLayerDigit5:
; layer digit $0584 += $0591 + carry $058B
    LDA LayerDigits+5           ; ADB9
    CLC                         ; ADBC
    ADC LayerIncrement+5        ; ADBD
    CLC                         ; ADC0
    ADC LayerCarry              ; ADC1
    CMP #$0A                    ; ADC4
    BCS B097_ADD1               ; ADC6
    STA LayerDigits+5           ; ADC8
    LDA #$00                    ; ADCB
    STA LayerCarry              ; ADCD
    RTS                         ; ADD0
B097_ADD1:
    SEC                         ; ADD1
    SBC #$0A                    ; ADD2
    STA LayerDigits+5           ; ADD4
    LDA #$01                    ; ADD7
    STA LayerCarry              ; ADD9
    RTS                         ; ADDC
ClearLayerIncrement:
; clears the increment digits $058C-$0591
    LDA #$00                    ; ADDD
    STA LayerIncrement          ; ADDF
    STA LayerIncrement+1        ; ADE2
    STA LayerIncrement+2        ; ADE5
    STA LayerIncrement+3        ; ADE8
    STA LayerIncrement+4        ; ADEB
    STA LayerIncrement+5        ; ADEE
    RTS                         ; ADF1
UpdateRecord:
; compares the layer digits $057F-$0584 with the record $0585-$058A from the top digit down
    LDA RecordDigits+5          ; ADF2
    CMP LayerDigits+5           ; ADF5
    BCC B097_AE32               ; ADF8
    BEQ B097_ADFD               ; ADFA
    RTS                         ; ADFC
B097_ADFD:
    LDA RecordDigits+4          ; ADFD
    CMP LayerDigits+4           ; AE00
    BCC B097_AE32               ; AE03
    BEQ B097_AE08               ; AE05
    RTS                         ; AE07
B097_AE08:
    LDA RecordDigits+3          ; AE08
    CMP LayerDigits+3           ; AE0B
    BCC B097_AE32               ; AE0E
    BEQ B097_AE13               ; AE10
    RTS                         ; AE12
B097_AE13:
    LDA RecordDigits+2          ; AE13
    CMP LayerDigits+2           ; AE16
    BCC B097_AE32               ; AE19
    BEQ B097_AE1E               ; AE1B
    RTS                         ; AE1D
B097_AE1E:
    LDA RecordDigits+1          ; AE1E
    CMP LayerDigits+1           ; AE21
    BCC B097_AE32               ; AE24
    BEQ B097_AE29               ; AE26
    RTS                         ; AE28
B097_AE29:
    LDA RecordDigits            ; AE29
    CMP LayerDigits             ; AE2C
    BCC B097_AE32               ; AE2F
    RTS                         ; AE31
B097_AE32:
    LDA LayerDigits+4           ; AE32
    STA RecordDigits+4          ; AE35
    LDA LayerDigits+3           ; AE38
    STA RecordDigits+3          ; AE3B
    LDA LayerDigits+2           ; AE3E
    STA RecordDigits+2          ; AE41
    LDA LayerDigits+1           ; AE44
    STA RecordDigits+1          ; AE47
    LDA LayerDigits             ; AE4A
    STA RecordDigits            ; AE4D
    RTS                         ; AE50
; data region $12EE51-$12EEB1 (unused): code: routines $AE51, $AE75, $AE7E, $AE9B that nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F): $AE51 loses a life (JSR $EA16, DEC $0592, then either respawn via $B7DE/$B671/$B775 or game over: state $44 with SetStateMajor at $AE75); $AE7E counts $0599 and on every third call sets sound $11 and adds a life (INC $0592), calling $B7E4; each ends in RTS
    .byte $20,$16,$EA,$AD,$92,$05,$38,$E9,$01,$8D,$92,$05,$C9,$FF,$F0,$14
    .byte $20,$DE,$B7,$A9,$00,$8D,$70,$05,$20,$71,$B6,$A9,$01,$8D,$95,$05
    .byte $20,$75,$B7,$60,$A9,$44,$20,$5E,$E1,$20,$43,$B7,$60,$AD,$99,$05
    .byte $18,$69,$01,$8D,$99,$05,$20,$E4,$B7,$A5,$3E,$29,$7F,$85,$3E,$20
    .byte $94,$E0,$AD,$99,$05,$C9,$03,$F0,$01,$60,$A9,$11,$8D,$DF,$0C,$A9
    .byte $00,$8D,$99,$05,$AD,$92,$05,$18,$69,$01,$8D,$92,$05,$20,$E4,$B7
    .byte $60
B097_AEB2:
    .addr B097_AEB4             ; AEB2
B097_AEB4:
    .addr B097_AEB6             ; AEB4
B097_AEB6:
    .addr B097_AEB8             ; AEB6
B097_AEB8:
    .addr B097_AEC1             ; AEB8
    .byte $80,$01,$00,$00,$00,$00,$FF
B097_AEC1:
    LDA PauseState              ; AEC1
    BNE B097_AEC9               ; AEC3
    JSR ClearObject             ; AEC5
    RTS                         ; AEC8
B097_AEC9:
    LDA #$80                    ; AEC9
    STA EVTSpeed,X              ; AECB
    LDA #$60                    ; AECE
    STA EVTDispY,X              ; AED0
    LDA #$70                    ; AED3
    STA EVTDispX,X              ; AED5
    LDA #$80                    ; AED8
    STA PauseState              ; AEDA
    RTS                         ; AEDC
UpdateHurtStandLeft:
; action 0: while hurt ($0595), CountDownHurtTimer and at its end clear $0595, frog type $09D0 = 1; picks the hurt or normal frames of the action-0 record ($A033)
    LDA HurtActive              ; AEDD
    CMP #$00                    ; AEE0
    BEQ B097_AF1E               ; AEE2
    JSR CountDownHurtTimer      ; AEE4
    LDA HurtTimerRunning        ; AEE7
    CMP #$00                    ; AEEA
    BNE B097_AEFD               ; AEEC
    LDA #$00                    ; AEEE
    STA HurtActive              ; AEF0
    LDA #$01                    ; AEF3
    STA ObjHitClass,X           ; AEF5
    LDA #$00                    ; AEF8
    STA ObjAnimFrame,X          ; AEFA
B097_AEFD:
    LDY #$00                    ; AEFD
    LDA B097_A03D,Y             ; AEFF
    STA ObjAnimTicks,X          ; AF02
    LDA B097_A03E,Y             ; AF05
    STA ObjAnimFrames,X         ; AF08
    LDA #<B097_A03F             ; AF0B
    STA HitCenterX              ; AF0D
    LDA #>B097_A03F             ; AF0F
    STA HitCenterX+1            ; AF11
    LDA HitCenterX              ; AF13
    STA ObjAnimListLo,X         ; AF15
    LDA HitCenterX+1            ; AF18
    STA ObjAnimListHi,X         ; AF1A
    RTS                         ; AF1D
B097_AF1E:
    LDY #$02                    ; AF1E
    LDA B097_A033,Y             ; AF20
    STA ObjAnimTicks,X          ; AF23
    LDA B097_A033+1,Y           ; AF26
    STA ObjAnimFrames,X         ; AF29
    LDA #<B097_A03B             ; AF2C
    STA HitCenterX              ; AF2E
    LDA #>B097_A03B             ; AF30
    STA HitCenterX+1            ; AF32
    LDA HitCenterX              ; AF34
    STA ObjAnimListLo,X         ; AF36
    LDA HitCenterX+1            ; AF39
    STA ObjAnimListHi,X         ; AF3B
    RTS                         ; AF3E
CheckFallStandLeft:
; action 0: by the touched object's type ($09D0 & $0F of the partner in $09E0) to FallLeftIfNoFloor or FallLeftUnlessContact
    LDA ObjHitBy,X              ; AF3F
    AND #$3F                    ; AF42
    TAY                         ; AF44
    LDA ObjHitClass,Y           ; AF45
    AND #$0F                    ; AF48
    JSR JumpTableA              ; AF4A
; data region $12EF4D-$12EF4E (table): entry 0 of the JumpTableA table at $AF4D (index ObjHitClass of the touched object AND #$0F; 10 words for types 0-9 up to the code at $AF61)
    .word FallLeftIfNoFloor     ; AF4D
    .word FallLeftIfNoFloor     ; AF4F
    .word FallLeftIfNoFloor     ; AF51
    .word FallLeftIfNoFloor     ; AF53
    .word FallLeftUnlessContact ; AF55
    .word FallLeftUnlessContact ; AF57
    .word FallLeftUnlessContact ; AF59
    .word FallLeftUnlessContact ; AF5B
; data region $12EF5D-$12EF60 (table): entries 8 and 9 of the JumpTableA table at $AF4D (index ObjHitClass of the touched object AND #$0F; 10 words up to the code at $AF61)
    .word FallLeftIfNoFloor     ; AF5D
    .word FallLeftIfNoFloor     ; AF5F
FallLeftIfNoFloor:
; types 0-3, 8, 9: not CheckObjectOnFloor -> action $0C
    JSR CheckObjectOnFloor      ; AF61
    BCC B097_AF67               ; AF64
    RTS                         ; AF66
B097_AF67:
    LDA #$0C                    ; AF67
    STA EVTAction,X             ; AF69
    LDA EVTConvert,X            ; AF6C
    AND #$8F                    ; AF6F
    ORA #$80                    ; AF71
    STA EVTConvert,X            ; AF73
    RTS                         ; AF76
; data region $12EF77-$12EF77 (unused): bank 097 $AF77: a second RTS ($60) directly after the RTS at $AF76 that ends the routine before it, followed by the routine $AF78; control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $AF77 and no branch targets it; no recording touches it
    .byte $60
FallLeftUnlessContact:
; types 4-7: without a contact flag ($09E0 bit 6), not on the floor -> action $0C
    LDA ObjHitBy,X              ; AF78
    AND #$40                    ; AF7B
    BNE B097_AF95               ; AF7D
    JSR CheckObjectOnFloor      ; AF7F
    BCC B097_AF85               ; AF82
    RTS                         ; AF84
B097_AF85:
    LDA #$0C                    ; AF85
    STA EVTAction,X             ; AF87
    LDA EVTConvert,X            ; AF8A
    AND #$8F                    ; AF8D
    ORA #$80                    ; AF8F
    STA EVTConvert,X            ; AF91
    RTS                         ; AF94
B097_AF95:
    RTS                         ; AF95
UpdateHurtWalkRight:
; as UpdateHurtStandLeft for action 5 (record $A0C5)
    LDA HurtActive              ; AF96
    CMP #$00                    ; AF99
    BEQ B097_AFD7               ; AF9B
    JSR CountDownHurtTimer      ; AF9D
    LDA HurtTimerRunning        ; AFA0
    CMP #$00                    ; AFA3
    BNE B097_AFB6               ; AFA5
    LDA #$00                    ; AFA7
    STA HurtActive              ; AFA9
    LDA #$01                    ; AFAC
    STA ObjHitClass,X           ; AFAE
    LDA #$00                    ; AFB1
    STA ObjAnimFrame,X          ; AFB3
B097_AFB6:
    LDY #$00                    ; AFB6
    LDA B097_A0D1,Y             ; AFB8
    STA ObjAnimTicks,X          ; AFBB
    LDA B097_A0D2,Y             ; AFBE
    STA ObjAnimFrames,X         ; AFC1
    LDA #<B097_A0D3             ; AFC4
    STA HitCenterX              ; AFC6
    LDA #>B097_A0D3             ; AFC8
    STA HitCenterX+1            ; AFCA
    LDA HitCenterX              ; AFCC
    STA ObjAnimListLo,X         ; AFCE
    LDA HitCenterX+1            ; AFD1
    STA ObjAnimListHi,X         ; AFD3
    RTS                         ; AFD6
B097_AFD7:
    LDY #$02                    ; AFD7
    LDA B097_A0C5,Y             ; AFD9
    STA ObjAnimTicks,X          ; AFDC
    LDA B097_A0C5+1,Y           ; AFDF
    STA ObjAnimFrames,X         ; AFE2
    LDA #<B097_A0CD             ; AFE5
    STA HitCenterX              ; AFE7
    LDA #>B097_A0CD             ; AFE9
    STA HitCenterX+1            ; AFEB
    LDA HitCenterX              ; AFED
    STA ObjAnimListLo,X         ; AFEF
    LDA HitCenterX+1            ; AFF2
    STA ObjAnimListHi,X         ; AFF4
    RTS                         ; AFF7
UpdateHurtStandRight:
; as UpdateHurtStandLeft for action 1 (record $A057)
    LDA HurtActive              ; AFF8
    CMP #$00                    ; AFFB
    BEQ B097_B039               ; AFFD
    JSR CountDownHurtTimer      ; AFFF
    LDA HurtTimerRunning        ; B002
    CMP #$00                    ; B005
    BNE B097_B018               ; B007
    LDA #$00                    ; B009
    STA HurtActive              ; B00B
    LDA #$01                    ; B00E
    STA ObjHitClass,X           ; B010
    LDA #$00                    ; B013
    STA ObjAnimFrame,X          ; B015
B097_B018:
    LDY #$00                    ; B018
    LDA B097_A061,Y             ; B01A
    STA ObjAnimTicks,X          ; B01D
    LDA B097_A062,Y             ; B020
    STA ObjAnimFrames,X         ; B023
    LDA #<B097_A063             ; B026
    STA HitCenterX              ; B028
    LDA #>B097_A063             ; B02A
    STA HitCenterX+1            ; B02C
    LDA HitCenterX              ; B02E
    STA ObjAnimListLo,X         ; B030
    LDA HitCenterX+1            ; B033
    STA ObjAnimListHi,X         ; B035
    RTS                         ; B038
B097_B039:
    LDY #$02                    ; B039
    LDA B097_A057,Y             ; B03B
    STA ObjAnimTicks,X          ; B03E
    LDA B097_A057+1,Y           ; B041
    STA ObjAnimFrames,X         ; B044
    LDA #<B097_A05F             ; B047
    STA HitCenterX              ; B049
    LDA #>B097_A05F             ; B04B
    STA HitCenterX+1            ; B04D
    LDA HitCenterX              ; B04F
    STA ObjAnimListLo,X         ; B051
    LDA HitCenterX+1            ; B054
    STA ObjAnimListHi,X         ; B056
    RTS                         ; B059
CheckFallStandRight:
; action 1: as CheckFallStandLeft with action $0D
    LDA ObjHitBy,X              ; B05A
    AND #$3F                    ; B05D
    TAY                         ; B05F
    LDA ObjHitClass,Y           ; B060
    AND #$0F                    ; B063
    JSR JumpTableA              ; B065
    .word FallRightIfNoFloor    ; B068
    .word FallRightIfNoFloor    ; B06A
    .word FallRightIfNoFloor    ; B06C
    .word FallRightIfNoFloor    ; B06E
    .word FallRightUnlessContact; B070
    .word FallRightUnlessContact; B072
    .word FallRightUnlessContact; B074
    .word FallRightUnlessContact; B076
; data region $12F078-$12F07B (table): entries 8 and 9 of the JumpTableA table at $B068 (index ObjHitClass of the touched object AND #$0F; 10 words for types 0-9 up to the code after it)
    .word FallRightIfNoFloor    ; B078
    .word FallRightIfNoFloor    ; B07A
FallRightIfNoFloor:
; not CheckObjectOnFloor -> action $0D
    JSR CheckObjectOnFloor      ; B07C
    BCC B097_B082               ; B07F
    RTS                         ; B081
B097_B082:
    LDA #$0D                    ; B082
    STA EVTAction,X             ; B084
    LDA EVTConvert,X            ; B087
    AND #$8F                    ; B08A
    ORA #$80                    ; B08C
    STA EVTConvert,X            ; B08E
    RTS                         ; B091
; data region $12F092-$12F092 (unused): bank 097 $B092: a second RTS ($60) directly after the RTS at $B091 that ends the routine before it, followed by the routine $B093; control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $B092 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $B091
    .byte $60
FallRightUnlessContact:
; without a contact flag, not on the floor -> action $0D
    LDA ObjHitBy,X              ; B093
    AND #$40                    ; B096
    BNE B097_B0B0               ; B098
    JSR CheckObjectOnFloor      ; B09A
    BCC B097_B0A0               ; B09D
    RTS                         ; B09F
B097_B0A0:
    LDA #$0D                    ; B0A0
    STA EVTAction,X             ; B0A2
    LDA EVTConvert,X            ; B0A5
    AND #$8F                    ; B0A8
    ORA #$80                    ; B0AA
    STA EVTConvert,X            ; B0AC
    RTS                         ; B0AF
B097_B0B0:
    RTS                         ; B0B0
CheckFallWalkRight:
; action 5: same code as CheckFallStandRight
    LDA ObjHitBy,X              ; B0B1
    AND #$3F                    ; B0B4
    TAY                         ; B0B6
    LDA ObjHitClass,Y           ; B0B7
    AND #$0F                    ; B0BA
    JSR JumpTableA              ; B0BC
    .word FallRightIfNoFloor_2  ; B0BF
    .word FallRightIfNoFloor_2  ; B0C1
    .word FallRightIfNoFloor_2  ; B0C3
    .word FallRightIfNoFloor_2  ; B0C5
    .word FallRightUnlessContact_2; B0C7
    .word FallRightUnlessContact_2; B0C9
    .word FallRightUnlessContact_2; B0CB
    .word FallRightUnlessContact_2; B0CD
; data region $12F0CF-$12F0D2 (table): entries 8 and 9 of the JumpTableA table at $B0BF (index ObjHitClass of the touched object AND #$0F; 10 words for types 0-9 up to the code after it)
    .word FallRightIfNoFloor_2  ; B0CF
    .word FallRightIfNoFloor_2  ; B0D1
FallRightIfNoFloor_2:
; same code as FallRightIfNoFloor
    JSR CheckObjectOnFloor      ; B0D3
    BCC B097_B0D9               ; B0D6
    RTS                         ; B0D8
B097_B0D9:
    LDA #$0D                    ; B0D9
    STA EVTAction,X             ; B0DB
    LDA EVTConvert,X            ; B0DE
    AND #$8F                    ; B0E1
    ORA #$80                    ; B0E3
    STA EVTConvert,X            ; B0E5
    RTS                         ; B0E8
; data region $12F0E9-$12F0E9 (unused): bank 097 $B0E9: a second RTS ($60) directly after the RTS at $B0E8 that ends the routine before it, followed by the routine $B0EA; control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $B0E9 and no branch targets it (the bytes at $B06B that would be a branch to it lie in a data table read by the CPU, not in code); its only flag in the recordings is the discarded read after the RTS at $B0E8
    .byte $60
FallRightUnlessContact_2:
; same code as FallRightUnlessContact
    LDA ObjHitBy,X              ; B0EA
    AND #$40                    ; B0ED
    BNE B097_B107               ; B0EF
    JSR CheckObjectOnFloor      ; B0F1
    BCC B097_B0F7               ; B0F4
    RTS                         ; B0F6
B097_B0F7:
    LDA #$0D                    ; B0F7
    STA EVTAction,X             ; B0F9
    LDA EVTConvert,X            ; B0FC
    AND #$8F                    ; B0FF
    ORA #$80                    ; B101
    STA EVTConvert,X            ; B103
    RTS                         ; B106
B097_B107:
    RTS                         ; B107
UpdateHurtWalkLeft:
; as UpdateHurtStandLeft for action 4 (record $A093)
    LDA HurtActive              ; B108
    CMP #$00                    ; B10B
    BEQ B097_B149               ; B10D
    JSR CountDownHurtTimer      ; B10F
    LDA HurtTimerRunning        ; B112
    CMP #$00                    ; B115
    BNE B097_B128               ; B117
    LDA #$00                    ; B119
    STA HurtActive              ; B11B
    LDA #$01                    ; B11E
    STA ObjHitClass,X           ; B120
    LDA #$00                    ; B123
    STA ObjAnimFrame,X          ; B125
B097_B128:
    LDY #$00                    ; B128
    LDA B097_A09F,Y             ; B12A
    STA ObjAnimTicks,X          ; B12D
    LDA B097_A0A0,Y             ; B130
    STA ObjAnimFrames,X         ; B133
    LDA #<B097_A0A1             ; B136
    STA HitCenterX              ; B138
    LDA #>B097_A0A1             ; B13A
    STA HitCenterX+1            ; B13C
    LDA HitCenterX              ; B13E
    STA ObjAnimListLo,X         ; B140
    LDA HitCenterX+1            ; B143
    STA ObjAnimListHi,X         ; B145
    RTS                         ; B148
B097_B149:
    LDY #$02                    ; B149
    LDA B097_A093,Y             ; B14B
    STA ObjAnimTicks,X          ; B14E
    LDA B097_A093+1,Y           ; B151
    STA ObjAnimFrames,X         ; B154
    LDA #<B097_A09B             ; B157
    STA HitCenterX              ; B159
    LDA #>B097_A09B             ; B15B
    STA HitCenterX+1            ; B15D
    LDA HitCenterX              ; B15F
    STA ObjAnimListLo,X         ; B161
    LDA HitCenterX+1            ; B164
    STA ObjAnimListHi,X         ; B166
    RTS                         ; B169
CheckFallWalkLeft:
; action 4: as CheckFallStandLeft
    LDA ObjHitBy,X              ; B16A
    AND #$3F                    ; B16D
    TAY                         ; B16F
    LDA ObjHitClass,Y           ; B170
    AND #$0F                    ; B173
    JSR JumpTableA              ; B175
    .word FallLeftIfNoFloor_2   ; B178
    .word FallLeftIfNoFloor_2   ; B17A
    .word FallLeftIfNoFloor_2   ; B17C
    .word FallLeftIfNoFloor_2   ; B17E
    .word FallLeftUnlessContact_2; B180
    .word FallLeftUnlessContact_2; B182
    .word FallLeftUnlessContact_2; B184
    .word FallLeftUnlessContact_2; B186
; data region $12F188-$12F18B (table): entries 8 and 9 of the JumpTableA table at $B178 (index ObjHitClass of the touched object AND #$0F; 10 words for types 0-9 up to the code after it)
    .word FallLeftIfNoFloor_2   ; B188
    .word FallLeftIfNoFloor_2   ; B18A
FallLeftIfNoFloor_2:
; same as FallLeftIfNoFloor
    JSR CheckObjectOnFloor      ; B18C
    BCC B097_B192               ; B18F
    RTS                         ; B191
B097_B192:
    LDA #$0C                    ; B192
    STA EVTAction,X             ; B194
    LDA EVTConvert,X            ; B197
    AND #$8F                    ; B19A
    ORA #$80                    ; B19C
    STA EVTConvert,X            ; B19E
    RTS                         ; B1A1
; data region $12F1A2-$12F1A2 (unused): bank 097 $B1A2: a second RTS ($60) directly after the RTS at $B1A1 that ends the routine before it, followed by the routine $B1A3; control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $B1A2 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $B1A1
    .byte $60
FallLeftUnlessContact_2:
; same as FallLeftUnlessContact
    LDA ObjHitBy,X              ; B1A3
    AND #$40                    ; B1A6
    BNE B097_B1C0               ; B1A8
    JSR CheckObjectOnFloor      ; B1AA
    BCC B097_B1B0               ; B1AD
    RTS                         ; B1AF
B097_B1B0:
    LDA #$0C                    ; B1B0
    STA EVTAction,X             ; B1B2
    LDA EVTConvert,X            ; B1B5
    AND #$8F                    ; B1B8
    ORA #$80                    ; B1BA
    STA EVTConvert,X            ; B1BC
    RTS                         ; B1BF
B097_B1C0:
    RTS                         ; B1C0
UpdateHurtJump:
; action 8: hurt timer as in UpdateHurtStandLeft; frames from the tables at $A43B / $A425 by air pose $056F and the facing bit (LoadWordFromTable)
    LDA HurtActive              ; B1C1
    CMP #$00                    ; B1C4
    BEQ B097_B216               ; B1C6
    JSR CountDownHurtTimer      ; B1C8
    LDA HurtTimerRunning        ; B1CB
    CMP #$00                    ; B1CE
    BNE B097_B1E1               ; B1D0
    LDA #$00                    ; B1D2
    STA HurtActive              ; B1D4
    LDA #$01                    ; B1D7
    STA ObjHitClass,X           ; B1D9
    LDA #$00                    ; B1DC
    STA ObjAnimFrame,X          ; B1DE
B097_B1E1:
    LDY #$00                    ; B1E1
    LDA B097_A439,Y             ; B1E3
    STA ObjAnimTicks,X          ; B1E6
    LDA B097_A43A,Y             ; B1E9
    STA ObjAnimFrames,X         ; B1EC
    LDA #<B097_A43B             ; B1EF
    STA HitCenterX              ; B1F1
    LDA #>B097_A43B             ; B1F3
    STA HitCenterX+1            ; B1F5
    LDA AirSteering             ; B1F7
    JSR LoadWordFromTable       ; B1FA
    LDA ObjFlags,X              ; B1FD
    AND #$40                    ; B200
    LSR A                       ; B202
    LSR A                       ; B203
    LSR A                       ; B204
    LSR A                       ; B205
    LSR A                       ; B206
    LSR A                       ; B207
    JSR LoadWordFromTable       ; B208
    LDA HitCenterX              ; B20B
    STA ObjAnimListLo,X         ; B20D
    LDA HitCenterX+1            ; B210
    STA ObjAnimListHi,X         ; B212
    RTS                         ; B215
B097_B216:
    LDY #$02                    ; B216
    LDA B097_A10F,Y             ; B218
    STA ObjAnimTicks,X          ; B21B
    LDA B097_A10F+1,Y           ; B21E
    STA ObjAnimFrames,X         ; B221
    LDA #<B097_A425             ; B224
    STA HitCenterX              ; B226
    LDA #>B097_A425             ; B228
    STA HitCenterX+1            ; B22A
    LDA AirSteering             ; B22C
    JSR LoadWordFromTable       ; B22F
    LDA ObjFlags,X              ; B232
    AND #$40                    ; B235
    LSR A                       ; B237
    LSR A                       ; B238
    LSR A                       ; B239
    LSR A                       ; B23A
    LSR A                       ; B23B
    LSR A                       ; B23C
    JSR LoadWordFromTable       ; B23D
    LDA HitCenterX              ; B240
    STA ObjAnimListLo,X         ; B242
    LDA HitCenterX+1            ; B245
    STA ObjAnimListHi,X         ; B247
    RTS                         ; B24A
UpdateHurtJumpRight:
; action 9: as UpdateHurtJump with the tables at $A4D9 / $A4C3
    LDA HurtActive              ; B24B
    CMP #$00                    ; B24E
    BEQ B097_B2A0               ; B250
    JSR CountDownHurtTimer      ; B252
    LDA HurtTimerRunning        ; B255
    CMP #$00                    ; B258
    BNE B097_B26B               ; B25A
    LDA #$00                    ; B25C
    STA HurtActive              ; B25E
    LDA #$01                    ; B261
    STA ObjHitClass,X           ; B263
    LDA #$00                    ; B266
    STA ObjAnimFrame,X          ; B268
B097_B26B:
    LDY #$00                    ; B26B
    LDA B097_A4D7,Y             ; B26D
    STA ObjAnimTicks,X          ; B270
    LDA B097_A4D8,Y             ; B273
    STA ObjAnimFrames,X         ; B276
    LDA #<B097_A4D9             ; B279
    STA HitCenterX              ; B27B
    LDA #>B097_A4D9             ; B27D
    STA HitCenterX+1            ; B27F
    LDA AirSteering             ; B281
    JSR LoadWordFromTable       ; B284
    LDA ObjFlags,X              ; B287
    AND #$40                    ; B28A
    LSR A                       ; B28C
    LSR A                       ; B28D
    LSR A                       ; B28E
    LSR A                       ; B28F
    LSR A                       ; B290
    LSR A                       ; B291
    JSR LoadWordFromTable       ; B292
    LDA HitCenterX              ; B295
    STA ObjAnimListLo,X         ; B297
    LDA HitCenterX+1            ; B29A
    STA ObjAnimListHi,X         ; B29C
    RTS                         ; B29F
B097_B2A0:
    LDY #$02                    ; B2A0
    LDA B097_A196,Y             ; B2A2
    STA ObjAnimTicks,X          ; B2A5
    LDA B097_A196+1,Y           ; B2A8
    STA ObjAnimFrames,X         ; B2AB
    LDA #<B097_A4C3             ; B2AE
    STA HitCenterX              ; B2B0
    LDA #>B097_A4C3             ; B2B2
    STA HitCenterX+1            ; B2B4
    LDA AirSteering             ; B2B6
    JSR LoadWordFromTable       ; B2B9
    LDA ObjFlags,X              ; B2BC
    AND #$40                    ; B2BF
    LSR A                       ; B2C1
    LSR A                       ; B2C2
    LSR A                       ; B2C3
    LSR A                       ; B2C4
    LSR A                       ; B2C5
    LSR A                       ; B2C6
    JSR LoadWordFromTable       ; B2C7
    LDA HitCenterX              ; B2CA
    STA ObjAnimListLo,X         ; B2CC
    LDA HitCenterX+1            ; B2CF
    STA ObjAnimListHi,X         ; B2D1
    RTS                         ; B2D4
UpdateHurtFallLeft:
; action $0C: as UpdateHurtJump (tables $A43B / $A425)
    LDA HurtActive              ; B2D5
    CMP #$00                    ; B2D8
    BEQ B097_B32A               ; B2DA
    JSR CountDownHurtTimer      ; B2DC
    LDA HurtTimerRunning        ; B2DF
    CMP #$00                    ; B2E2
    BNE B097_B2F5               ; B2E4
    LDA #$00                    ; B2E6
    STA HurtActive              ; B2E8
    LDA #$01                    ; B2EB
    STA ObjHitClass,X           ; B2ED
    LDA #$00                    ; B2F0
    STA ObjAnimFrame,X          ; B2F2
B097_B2F5:
    LDY #$00                    ; B2F5
    LDA B097_A439,Y             ; B2F7
    STA ObjAnimTicks,X          ; B2FA
    LDA B097_A43A,Y             ; B2FD
    STA ObjAnimFrames,X         ; B300
    LDA #<B097_A43B             ; B303
    STA HitCenterX              ; B305
    LDA #>B097_A43B             ; B307
    STA HitCenterX+1            ; B309
    LDA AirSteering             ; B30B
    JSR LoadWordFromTable       ; B30E
    LDA ObjFlags,X              ; B311
    AND #$40                    ; B314
    LSR A                       ; B316
    LSR A                       ; B317
    LSR A                       ; B318
    LSR A                       ; B319
    LSR A                       ; B31A
    LSR A                       ; B31B
    JSR LoadWordFromTable       ; B31C
    LDA HitCenterX              ; B31F
    STA ObjAnimListLo,X         ; B321
    LDA HitCenterX+1            ; B324
    STA ObjAnimListHi,X         ; B326
    RTS                         ; B329
B097_B32A:
    LDY #$02                    ; B32A
    LDA B097_A41D,Y             ; B32C
    STA ObjAnimTicks,X          ; B32F
    LDA B097_A41D+1,Y           ; B332
    STA ObjAnimFrames,X         ; B335
    LDA #<B097_A425             ; B338
    STA HitCenterX              ; B33A
    LDA #>B097_A425             ; B33C
    STA HitCenterX+1            ; B33E
    LDA AirSteering             ; B340
    JSR LoadWordFromTable       ; B343
    LDA ObjFlags,X              ; B346
    AND #$40                    ; B349
    LSR A                       ; B34B
    LSR A                       ; B34C
    LSR A                       ; B34D
    LSR A                       ; B34E
    LSR A                       ; B34F
    LSR A                       ; B350
    JSR LoadWordFromTable       ; B351
    LDA HitCenterX              ; B354
    STA ObjAnimListLo,X         ; B356
    LDA HitCenterX+1            ; B359
    STA ObjAnimListHi,X         ; B35B
    RTS                         ; B35E
UpdateHurtFallRight:
; action $0D: as UpdateHurtJump with the tables at $A4D9 / $A4C3
    LDA HurtActive              ; B35F
    CMP #$00                    ; B362
    BEQ B097_B3B4               ; B364
    JSR CountDownHurtTimer      ; B366
    LDA HurtTimerRunning        ; B369
    CMP #$00                    ; B36C
    BNE B097_B37F               ; B36E
    LDA #$00                    ; B370
    STA HurtActive              ; B372
    LDA #$01                    ; B375
    STA ObjHitClass,X           ; B377
    LDA #$00                    ; B37A
    STA ObjAnimFrame,X          ; B37C
B097_B37F:
    LDY #$00                    ; B37F
    LDA B097_A4D7,Y             ; B381
    STA ObjAnimTicks,X          ; B384
    LDA B097_A4D8,Y             ; B387
    STA ObjAnimFrames,X         ; B38A
    LDA #<B097_A4D9             ; B38D
    STA HitCenterX              ; B38F
    LDA #>B097_A4D9             ; B391
    STA HitCenterX+1            ; B393
    LDA AirSteering             ; B395
    JSR LoadWordFromTable       ; B398
    LDA ObjFlags,X              ; B39B
    AND #$40                    ; B39E
    LSR A                       ; B3A0
    LSR A                       ; B3A1
    LSR A                       ; B3A2
    LSR A                       ; B3A3
    LSR A                       ; B3A4
    LSR A                       ; B3A5
    JSR LoadWordFromTable       ; B3A6
    LDA HitCenterX              ; B3A9
    STA ObjAnimListLo,X         ; B3AB
    LDA HitCenterX+1            ; B3AE
    STA ObjAnimListHi,X         ; B3B0
    RTS                         ; B3B3
B097_B3B4:
    LDY #$02                    ; B3B4
    LDA B097_A4BB,Y             ; B3B6
    STA ObjAnimTicks,X          ; B3B9
    LDA B097_A4BB+1,Y           ; B3BC
    STA ObjAnimFrames,X         ; B3BF
    LDA #<B097_A4C3             ; B3C2
    STA HitCenterX              ; B3C4
    LDA #>B097_A4C3             ; B3C6
    STA HitCenterX+1            ; B3C8
    LDA AirSteering             ; B3CA
    JSR LoadWordFromTable       ; B3CD
    LDA ObjFlags,X              ; B3D0
    AND #$40                    ; B3D3
    LSR A                       ; B3D5
    LSR A                       ; B3D6
    LSR A                       ; B3D7
    LSR A                       ; B3D8
    LSR A                       ; B3D9
    LSR A                       ; B3DA
    JSR LoadWordFromTable       ; B3DB
    LDA HitCenterX              ; B3DE
    STA ObjAnimListLo,X         ; B3E0
    LDA HitCenterX+1            ; B3E3
    STA ObjAnimListHi,X         ; B3E5
    RTS                         ; B3E8
HurtPlayer:
; life $0592 -= 3; below 0: life 8, DrawLifeHearts, clears the frog, major state $44, StartGameOverWait
    LDA LifeHearts              ; B3E9
    SEC                         ; B3EC
    SBC #$03                    ; B3ED
    STA LifeHearts              ; B3EF
    LDA LifeHearts              ; B3F2
    BMI B097_B3F8               ; B3F5
    RTS                         ; B3F7
B097_B3F8:
    TXA                         ; B3F8
    PHA                         ; B3F9
    LDA #$08                    ; B3FA
    STA LifeHearts              ; B3FC
    JSR DrawLifeHearts          ; B3FF
    PLA                         ; B402
    TAX                         ; B403
    JSR ClearObject             ; B404
    LDA #$44                    ; B407
    JSR SetStateMajor           ; B409
    JSR StartGameOverWait       ; B40C
    RTS                         ; B40F
AddLife:
; sound $16; life $0592 += 1 up to 7
    LDA #$16                    ; B410
    STA SndRequest              ; B412
    LDA LifeHearts              ; B415
    CMP #$07                    ; B418
    BCS B097_B426               ; B41A
    LDA LifeHearts              ; B41C
    CLC                         ; B41F
    ADC #$01                    ; B420
    STA LifeHearts              ; B422
    RTS                         ; B425
B097_B426:
    RTS                         ; B426
B097_B427:
    CLC                         ; B427
    RTS                         ; B428
CheckPlayerAtScreenTop:
; frog Y - camera $8C < $10: by action, sound $10, StartHurtTimer, Y += 8, action $0C, HurtPlayer, carry set
    LDA EVTYPosiL,X             ; B429
    SEC                         ; B42C
    SBC CameraY                 ; B42D
    CMP #$10                    ; B42F
    BCS B097_B427               ; B431
    LDA EVTAction,X             ; B433
    JSR JumpTableA              ; B436
    .word ObjAction0_2_4_6_8_A_C; B439
    .word ObjAction1_3_5_7_9_B_D; B43B
    .word ObjAction0_2_4_6_8_A_C; B43D
    .word ObjAction1_3_5_7_9_B_D; B43F
    .word ObjAction0_2_4_6_8_A_C; B441
    .word ObjAction1_3_5_7_9_B_D; B443
; data region $12F445-$12F454 (table): entries 6-13 of the JumpTableA table at $B439, indexed by EVTAction (14 words up to the code at $B455)
    .word ObjAction0_2_4_6_8_A_C; B445
    .word ObjAction1_3_5_7_9_B_D; B447
    .word ObjAction0_2_4_6_8_A_C; B449
    .word ObjAction1_3_5_7_9_B_D; B44B
    .word ObjAction0_2_4_6_8_A_C; B44D
    .word ObjAction1_3_5_7_9_B_D; B44F
    .word ObjAction0_2_4_6_8_A_C; B451
    .word ObjAction1_3_5_7_9_B_D; B453
ObjAction0_2_4_6_8_A_C:
    LDA #$10                    ; B455
    STA SndRequest              ; B457
    LDA #$01                    ; B45A
    STA HurtActive              ; B45C
    JSR StartHurtTimer          ; B45F
    LDA EVTYPosiL,X             ; B462
    CLC                         ; B465
    ADC #$08                    ; B466
    STA EVTYPosiL,X             ; B468
    LDA ObjYHi,X                ; B46B
    ADC #$00                    ; B46E
    STA ObjYHi,X                ; B470
    LDA #$0C                    ; B473
    STA EVTAction,X             ; B475
    LDA EVTConvert,X            ; B478
    AND #$8F                    ; B47B
    ORA #$80                    ; B47D
    STA EVTConvert,X            ; B47F
    JSR HurtPlayer              ; B482
    SEC                         ; B485
    RTS                         ; B486
ObjAction1_3_5_7_9_B_D:
    LDA #$10                    ; B487
    STA SndRequest              ; B489
    LDA #$01                    ; B48C
    STA HurtActive              ; B48E
    JSR StartHurtTimer          ; B491
    LDA EVTYPosiL,X             ; B494
    CLC                         ; B497
    ADC #$08                    ; B498
    STA EVTYPosiL,X             ; B49A
    LDA ObjYHi,X                ; B49D
    ADC #$00                    ; B4A0
    STA ObjYHi,X                ; B4A2
    LDA #$0D                    ; B4A5
    STA EVTAction,X             ; B4A7
    LDA EVTConvert,X            ; B4AA
    AND #$8F                    ; B4AD
    ORA #$80                    ; B4AF
    STA EVTConvert,X            ; B4B1
    JSR HurtPlayer              ; B4B4
    SEC                         ; B4B7
    RTS                         ; B4B8
CheckPlayerAtScreenBottom:
; frog Y - camera $8C >= $E8
    LDA EVTYPosiL,X             ; B4B9
    SEC                         ; B4BC
    SBC CameraY                 ; B4BD
    CMP #$E8                    ; B4BF
    BCS B097_B4C4               ; B4C1
    RTS                         ; B4C3
B097_B4C4:
    LDA #$18                    ; B4C4
    STA SndRequest              ; B4C6
    TXA                         ; B4C9
    PHA                         ; B4CA
    LDA #$08                    ; B4CB
    STA LifeHearts              ; B4CD
    JSR DrawLifeHearts          ; B4D0
    PLA                         ; B4D3
    TAX                         ; B4D4
    JSR ClearObject             ; B4D5
    LDA #$44                    ; B4D8
    JSR SetStateMajor           ; B4DA
    JSR StartGameOverWait       ; B4DD
    RTS                         ; B4E0
B097_B4E1:
; data region $12F4E1-$12F4E1 (table): bank 097 $B4E1: low byte of entry 0 (word $B4E3, the set list) of the group list $B4E1 of object type 2 (type table $A001 entry 2), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $B4E2 at $E97A, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $B4E0, so its own flag proves nothing
    .addr B097_B4E3             ; B4E1
B097_B4E3:
    .addr B097_B4E5             ; B4E3
B097_B4E5:
    .addr B097_B4E9             ; B4E5
    .addr B097_B4F3             ; B4E7
B097_B4E9:
    .addr B097_B4F2             ; B4E9
    .byte $10,$01,$00,$00,$00,$00,$21
B097_B4F2:
    RTS                         ; B4F2
B097_B4F3:
; data region $12F4F3-$12F4F3 (table): bank 097 $B4F3: low byte of the handler word $B501 at +0 of action record $B4F3 (object type 2, group 0, set 0, action 1: entry 1 of action list $B4E5), read by EVTCVTFun $E9A7 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $B4F4 at $E9AD; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $B501 runs), so this byte is really read; it is also the discarded read after the RTS at $B4F2, which is why its own flag proves nothing
    .addr B097_B501             ; B4F3
    .byte $08,$06,$00,$00,$00,$00,$21,$20,$22,$21,$20,$21
B097_B501:
    JSR CheckAnimationEnd       ; B501
    BNE B097_B515               ; B504
    LDA #$00                    ; B506
    STA EVTAction,X             ; B508
    LDA EVTConvert,X            ; B50B
    AND #$8F                    ; B50E
    ORA #$80                    ; B510
    STA EVTConvert,X            ; B512
B097_B515:
    RTS                         ; B515
B097_B516:
; data region $12F516-$12F516 (table): bank 097 $B516: low byte of the word $B518 at $B516, entry 0 of the group list of object type 3 (entry 3, word at $A007, of the type table $A001), read by EVTCVTFun (LDA ($02),Y with Y = 2 * (ObjAnimSet >> 4)) just before the high byte $B517; the rest of type 3's tables is noted at $B517 (the map object list creates type-3 objects, which the recordings did not reach); its only flag in the recordings is the discarded read after the RTS at $B515
    .addr B097_B518             ; B516
B097_B518:
    .addr B097_B51A             ; B518
B097_B51A:
    .addr B097_B51C             ; B51A
B097_B51C:
    .addr B097_B527             ; B51C
    .byte $04,$03,$00,$00,$00,$00,$23,$24,$25
B097_B527:
; data region $12F527-$12F527 (code): RTS: the handler $B527 of the type 3 action record $B51C, called through EVTCVTFun for spawned type-3 objects
    RTS                         ; B527
B097_B528:
; data region $12F528-$12F528 (table): first byte of a data block right after an RTS: the word at file $12E009 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B097_B52A             ; B528
B097_B52A:
    .addr B097_B52C             ; B52A
B097_B52C:
    .addr B097_B52E             ; B52C
B097_B52E:
    .addr B097_B537             ; B52E
    .byte $10,$01,$00,$00,$00,$00,$26
B097_B537:
    RTS                         ; B537
B097_B538:
; data region $12F538-$12F538 (table): bank 097 $B538: low byte of entry 0 (word $B53A, the set list) of the group list $B538 of object type 5 (type table $A001 entry 5), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $B539 at $E97A, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $B537, so its own flag proves nothing
    .addr B097_B53A             ; B538
B097_B53A:
    .addr B097_B53C             ; B53A
B097_B53C:
    .addr B097_B53E             ; B53C
B097_B53E:
    .addr B097_B549             ; B53E
    .byte $04,$03,$00,$00,$00,$00,$25,$24,$23
B097_B549:
    RTS                         ; B549
B097_B54A:
; data region $12F54A-$12F54A (table): bank 097 $B54A: low byte of entry 0 (word $B54C, the set list) of the group list $B54A of object type 6 (type table $A001 entry 6), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $B54B at $E97A, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $B549, so its own flag proves nothing
    .addr B097_B54C             ; B54A
B097_B54C:
    .addr B097_B54E             ; B54C
B097_B54E:
    .addr B097_B554             ; B54E
; data region $12F550-$12F553 (table): $B550-$B553: entries 1 and 2 ($B55E, $B581) of the type-6 action list $B54E, read by EVTCVTFun with index EVTAction*2: all 18 type-6 records of the map object list (bank 093 $8001, records 0, 7, 13, 16, ...) have hit class 7 (byte +8), so when the frog lands on one ContactType7 ($AB78; ObjAction8_C_5 $ABAA, ObjAction9_D_5) gives it action 1, and its action-1 handler $B567 gives it action 2 (LDA #$02 at $B571)
    .addr B097_B55E             ; B550
    .addr B097_B581             ; B552
B097_B554:
    .addr B097_B55D             ; B554
    .byte $10,$01,$00,$00,$00,$00,$27
B097_B55D:
    RTS                         ; B55D
B097_B55E:
; data region $12F55E-$12F55E (table): bank 097 $B55E: first byte (low byte of the handler word $B567) of the action-1 record $B55E of object type 6, entry 1 (word at $B550) of its action list $B54E, read by EVTCVTFun $E9A7 (LDA ($04),Y with Y = 0) just before the high byte $B55F at $E9AD; a type-6 object is given action 1 by ContactType7 ($AB78), see the note at $B55F for the rest of the record; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $B55D
    .addr B097_B567             ; B55E
    .byte $10,$01,$00,$00,$00,$00,$27
B097_B567:
; data region $12F567-$12F580 (code): handler $B567 of the type-6 action record $B55E, called through EVTCVTFun in action 1: JSR CheckAnimationEnd ($EDEF), then ObjHitClass 0, action 2 and EVTConvert bit 7 (STA $0970,X); action 1 is given by ContactType7 ($AB78) when the frog lands on a type-6 object
    JSR CheckAnimationEnd       ; B567
    BNE B097_B580               ; B56A
    LDA #$00                    ; B56C
    STA ObjHitClass,X           ; B56E
    LDA #$02                    ; B571
    STA EVTAction,X             ; B573
    LDA EVTConvert,X            ; B576
    AND #$8F                    ; B579
    ORA #$80                    ; B57B
    STA EVTConvert,X            ; B57D
B097_B580:
    RTS                         ; B580
B097_B581:
; data region $12F581-$12F58E (table): action record $B581 (entry 2 of the type-6 action list $B54E): handler $B58F, frame time $0A, 6 frames $28-$2C, $27; read by EVTCVTFun for a type-6 object in action 2 (set by the handler $B567 at $B571)
    .addr B097_B58F             ; B581
    .byte $0A,$06,$00,$00,$00,$00,$28,$29,$2A,$2B,$2C,$27
B097_B58F:
; data region $12F58F-$12F5A8 (code): handler $B58F of the type-6 action record $B581, called through EVTCVTFun in action 2: JSR CheckAnimationEnd ($EDEF), then ObjHitClass 7 again, action 0 and EVTConvert bit 7
    JSR CheckAnimationEnd       ; B58F
    BNE B097_B5A8               ; B592
    LDA #$07                    ; B594
    STA ObjHitClass,X           ; B596
    LDA #$00                    ; B599
    STA EVTAction,X             ; B59B
    LDA EVTConvert,X            ; B59E
    AND #$8F                    ; B5A1
    ORA #$80                    ; B5A3
    STA EVTConvert,X            ; B5A5
B097_B5A8:
    RTS                         ; B5A8
CapFallSpeed:
; once the Y speed $0920,X reaches 7, ClearObjectAccelY
    LDA ObjSpeedYLo,X           ; B5A9
    BEQ B097_B5B8               ; B5AC
    LDA ObjSpeedYLo,X           ; B5AE
    CMP #$07                    ; B5B1
    BCC B097_B5B8               ; B5B3
    JSR ClearObjectAccelY       ; B5B5
B097_B5B8:
    RTS                         ; B5B8
State4Dispatch:
; major state 4 (called as JSR $B5B9 from StateMajor4): jump table on the low nibble, State40-State44
    LDA StateMajor              ; B5B9
    AND #$0F                    ; B5BB
    JSR JumpTableA              ; B5BD
    .word State40               ; B5C0
    .word State41               ; B5C2
    .word State42               ; B5C4
    .word State43               ; B5C6
    .word State44               ; B5C8
State40:
    LDA #$88                    ; B5CA
    STA PPUCTRL_Shadow          ; B5CC
    LDA #$00                    ; B5CE
    STA MapGfxBits              ; B5D0
    LDA #$00                    ; B5D2
    STA CameraY                 ; B5D4
    LDA #$00                    ; B5D6
    STA CameraY+1               ; B5D8
    LDA #$00                    ; B5DA
    STA CameraX                 ; B5DC
    LDA #$00                    ; B5DE
    STA CameraX+1               ; B5E0
    LDA #$00                    ; B5E2
    STA CamScreenRow            ; B5E4
    LDA #$00                    ; B5E6
    STA CamScreenCol            ; B5E8
    LDA #$00                    ; B5EA
    STA CamMetaCol              ; B5EC
    STA CamMetaRow              ; B5EE
    JSR InitPlayState           ; B5F0
    JSR DrawStatusBar           ; B5F3
    JSR SpawnPlayer             ; B5F6
    LDA MapWrapFlags            ; B5F9
    ORA #$80                    ; B5FC
    STA MapWrapFlags            ; B5FE
    LDY MapSelect               ; B601
    LDA B097_B7D9,Y             ; B604
    STA MapNumber               ; B607
    JSR LoadMap                 ; B609
    LDA #$01                    ; B60C
    STA SndRequest              ; B60E
    JSR EnableStatusBarSplit    ; B611
    LDA #$41                    ; B614
    JSR SetStateMajor           ; B616
    RTS                         ; B619
State41:
    LDA #$42                    ; B61A
    JSR SetStateMajor           ; B61C
    RTS                         ; B61F
State42:
    LDA ObjYHi                  ; B620
    CMP #$1F                    ; B623
    BNE B097_B62E               ; B625
    LDA EVTYPosiL               ; B627
    CMP #$F0                    ; B62A
    BCC B097_B62E               ; B62C
B097_B62E:
    LDA PadHeld                 ; B62E
    AND #$7F                    ; B630
    STA PadHeld                 ; B632
    LDA PadPressed              ; B634
    AND #$7F                    ; B636
    STA PadPressed              ; B638
    JSR SetAutoScrollSpeed      ; B63A
    JSR CountLayer              ; B63D
    JSR UpdateStatusBar         ; B640
    JSR ClearOffscreenObjects   ; B643
    JSR HandlePause             ; B646
    RTS                         ; B649
State43:
    LDA #$FE                    ; B64A
    STA SndRequest              ; B64C
    LDA #$40                    ; B64F
    JSR SetStateMajor           ; B651
    RTS                         ; B654
State44:
    JSR CountDownGameOverWait   ; B655
    LDA GameOverWaitRunning     ; B658
    CMP #$00                    ; B65B
    BEQ B097_B660               ; B65D
    RTS                         ; B65F
B097_B660:
    JSR ClearAllObjects         ; B660
    JSR DisableStatusBarSplit   ; B663
    LDA #$FE                    ; B666
    STA SndRequest              ; B668
    LDA #$20                    ; B66B
    JSR SetStateMajor           ; B66D
    RTS                         ; B670
SpawnPlayer:
; object record at $0C02 (type 0, Y $80, X $98) spawned with SpawnObjectSlot0
    LDA #$00                    ; B671
    STA SpawnType               ; B673
    LDA #$01                    ; B676
    STA SpawnAction             ; B678
    LDA #$00                    ; B67B
    STA SpawnAnimSet            ; B67D
    LDA #$00                    ; B680
    STA SpawnAngle              ; B682
    LDA #$80                    ; B685
    STA SpawnY                  ; B687
    LDA #$00                    ; B68A
    STA SpawnYHi                ; B68C
    LDA #$98                    ; B68F
    STA SpawnX                  ; B691
    LDA #$00                    ; B694
    STA SpawnXHi                ; B696
    LDA #$02                    ; B699
    STA SpawnHitClass           ; B69B
    LDA #$00                    ; B69E
    STA SpawnFlags              ; B6A0
    LDA #$FF                    ; B6A3
    STA SpawnHealth             ; B6A5
    LDA #$00                    ; B6A8
    STA SpawnDamage             ; B6AA
    LDA #$0E                    ; B6AD
    STA SpawnProBank            ; B6AF
    LDA #$0C                    ; B6B2
    STA SpawnFrameBank          ; B6B4
    LDA #$02                    ; B6B7
    STA SpawnSpriteAttr         ; B6B9
    LDA #$00                    ; B6BC
    STA SpawnByte15             ; B6BE
    LDA #$02                    ; B6C1
    STA $04                     ; B6C3
    LDA #$0C                    ; B6C5
    STA $05                     ; B6C7
    JSR EmptyRoutineEE17        ; B6C9
    JSR SpawnObjectSlot0        ; B6CC
    RTS                         ; B6CF
InitPlayState:
; clears the frog's state variables, StartHurtTimer, $059A timer
    JSR ClearAirPose            ; B6D0
    LDA #$00                    ; B6D3
    STA Unused0570              ; B6D5
    LDA #$00                    ; B6D8
    STA PlayStateBytes          ; B6DA
    STA PlayStateBytes+1        ; B6DD
    LDA #$00                    ; B6E0
    STA PlayStateBytes+3        ; B6E2
    LDA #$03                    ; B6E5
    STA PlayStateBytes+4        ; B6E7
    LDA #$03                    ; B6EA
    STA PlayStateBytes+5        ; B6EC
    LDA #$68                    ; B6EF
    STA PlayStateBytes+6        ; B6F1
    LDA #$01                    ; B6F4
    STA PlayStateBytes+7        ; B6F6
    LDA #$0F                    ; B6F9
    STA PlayStateBytes+8        ; B6FB
    LDA #$01                    ; B6FE
    STA HurtActive              ; B700
    JSR StartHurtTimer          ; B703
    JSR InitTimer059A           ; B706
    LDA #$00                    ; B709
    STA LastLayerScreen         ; B70B
    RTS                         ; B70E
; data region $12F70F-$12F70F (unused): bank 097 $B70F: opcode byte ($AD) of LDA $0574, the first instruction of the routine $B70F-$B725 that nothing calls (LDA $0574, BNE $B72B, LDA $0573, CMP #$01, BEQ $B726, LDA $0573, BNE $B72B, LDA #$00, STA $0575, RTS), the rest of which is noted at $B710; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $B70F and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $B70E
    .byte $AD
; data region $12F710-$12F742 (unused): code: the timer routine $B70F (from its second byte; counts $0573/$0574 down, $0575 flag, sound $01 via $0CDF) and the RTS at $B742; nothing calls $B70F or $B726 (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F)
    .byte $74,$05,$D0,$17,$AD,$73,$05,$C9,$01,$F0,$0B,$AD,$73,$05,$D0,$0B
    .byte $A9,$00,$8D,$75,$05,$60,$A9,$01,$8D,$DF,$0C,$AD,$73,$05,$38,$E9
    .byte $01,$8D,$73,$05,$AD,$74,$05,$E9,$00,$8D,$74,$05,$A9,$01,$8D,$75
    .byte $05,$60,$60
StartGameOverWait:
; $057C/$057D = $158 frames
    LDA #$58                    ; B743
    STA GameOverWait            ; B745
    LDA #$01                    ; B748
    STA GameOverWait+1          ; B74A
    RTS                         ; B74D
CountDownGameOverWait:
; decrements $057C/$057D; $057E = 0 when done (polled by State44)
    LDA GameOverWait            ; B74E
    BNE B097_B75E               ; B751
    CMP GameOverWait+1          ; B753
    BNE B097_B75E               ; B756
    LDA #$00                    ; B758
    STA GameOverWaitRunning     ; B75A
    RTS                         ; B75D
B097_B75E:
    LDA GameOverWait            ; B75E
    SEC                         ; B761
    SBC #$01                    ; B762
    STA GameOverWait            ; B764
    LDA GameOverWait+1          ; B767
    SBC #$00                    ; B76A
    STA GameOverWait+1          ; B76C
    LDA #$01                    ; B76F
    STA GameOverWaitRunning     ; B771
    RTS                         ; B774
StartHurtTimer:
; $0596/$0597 = $C0 frames
    LDA #$C0                    ; B775
    STA HurtTimer               ; B777
    LDA #$00                    ; B77A
    STA HurtTimer+1             ; B77C
    RTS                         ; B77F
CountDownHurtTimer:
; decrements $0596/$0597 while not zero; $0598 = 1 while counting, 0 when done
    LDA HurtTimer               ; B780
    BNE B097_B790               ; B783
    CMP HurtTimer+1             ; B785
    BNE B097_B790               ; B788
    LDA #$00                    ; B78A
    STA HurtTimerRunning        ; B78C
    RTS                         ; B78F
B097_B790:
    LDA HurtTimer               ; B790
    SEC                         ; B793
    SBC #$01                    ; B794
    STA HurtTimer               ; B796
    LDA HurtTimer+1             ; B799
    SBC #$00                    ; B79C
    STA HurtTimer+1             ; B79E
    LDA #$01                    ; B7A1
    STA HurtTimerRunning        ; B7A3
    RTS                         ; B7A6
InitTimer059A:
; $059A = 2, $059B = 0 (no instruction in the module reads them)
    LDA #$02                    ; B7A7
    STA Timer059A               ; B7A9
    LDA #$00                    ; B7AC
    STA Timer059A+1             ; B7AE
    RTS                         ; B7B1
; data region $12F7B2-$12F7B2 (unused): bank 097 $B7B2: opcode byte ($AD) of LDA $059A, the first instruction of the routine $B7B2-$B7C1 that nothing calls (LDA $059A, BNE $B7C2, CMP $059B, BNE $B7C2, LDA #$00, STA $059C, RTS), the rest of which is noted at $B7B3; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $B7B2 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $B7B1
    .byte $AD
; data region $12F7B3-$12F7D8 (unused): code: the counter routine $B7B2 (from its second byte; counts $059A/$059B down and sets $059C); nothing calls it (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F); InitTimer059A sets the counter but no other code reads it
    .byte $9A,$05,$D0,$0B,$CD,$9B,$05,$D0,$06,$A9,$00,$8D,$9C,$05,$60,$AD
    .byte $9A,$05,$38,$E9,$01,$8D,$9A,$05,$AD,$9B,$05,$E9,$00,$8D,$9B,$05
    .byte $A9,$01,$8D,$9C,$05,$60
B097_B7D9:
    .byte $00
; data region $12F7DA-$12F7DD (unused): entries 1-4 of the map number table $B7D9 (read at $B604 with MapSelect): MapSelect ($0571) is only ever 0 (InitPlayerState stores 0, nothing else writes it)
    .byte $00,$00,$00,$00
ClearAirPose:
; air pose $056F = 0
    LDA #$00                    ; B7DE
    STA AirSteering             ; B7E0
    RTS                         ; B7E3
; data region $12F7E4-$12F7E4 (unused): bank 097 $B7E4: opcode byte ($AD) of LDA $0599, the first instruction of the never-run routine $B7E4 (LDA $0599, JSR JumpTableA with four entries $B7F2/$B827/$B85C/$B891), the rest of which is noted at $B7E5; its only callers are JSR $B7E4 at $AE87 and $AEAE, both inside the routine $AE7E that nothing calls (noted at $AE7E): no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $B7E4 anywhere else and no branch targets it (the pairs at $AE88 and $AEAF are those JSR operands); its only flag in the recordings is the discarded read after the RTS at $B7E3
    .byte $AD
; data region $12F7E5-$12F8C7 (unused): code: the routine $B7E4 (from its second byte) and the four routines of its JumpTableA ($B7F2, $B827, $B85C, $B891, picked by $0599) that queue three tile bytes from $B8C6 into the $0300 buffer, plus the two bytes at $B8C6-$B8C7 they read; $B7E4 is called only from $AE87/$AEAE in the uncalled routine $AE7E
    .byte $99,$05,$20,$49,$E1,$F2,$B7,$27,$B8,$5C,$B8,$91,$B8,$A6,$2D,$A9
    .byte $20,$9D,$00,$03,$E8,$A9,$89,$9D,$00,$03,$E8,$A9,$42,$9D,$00,$03
    .byte $E8,$A9,$00,$A8,$B9,$C6,$B8,$9D,$00,$03,$A9,$00,$A8,$E8,$B9,$C6
    .byte $B8,$9D,$00,$03,$A9,$00,$A8,$E8,$B9,$C6,$B8,$9D,$00,$03,$E8,$86
    .byte $2D,$60,$A6,$2D,$A9,$20,$9D,$00,$03,$E8,$A9,$89,$9D,$00,$03,$E8
    .byte $A9,$42,$9D,$00,$03,$E8,$A9,$00,$A8,$B9,$C6,$B8,$9D,$00,$03,$A9
    .byte $00,$A8,$E8,$B9,$C6,$B8,$9D,$00,$03,$A9,$01,$A8,$E8,$B9,$C6,$B8
    .byte $9D,$00,$03,$E8,$86,$2D,$60,$A6,$2D,$A9,$20,$9D,$00,$03,$E8,$A9
    .byte $89,$9D,$00,$03,$E8,$A9,$42,$9D,$00,$03,$E8,$A9,$00,$A8,$B9,$C6
    .byte $B8,$9D,$00,$03,$A9,$01,$A8,$E8,$B9,$C6,$B8,$9D,$00,$03,$A9,$01
    .byte $A8,$E8,$B9,$C6,$B8,$9D,$00,$03,$E8,$86,$2D,$60,$A6,$2D,$A9,$20
    .byte $9D,$00,$03,$E8,$A9,$89,$9D,$00,$03,$E8,$A9,$42,$9D,$00,$03,$E8
    .byte $A9,$01,$A8,$B9,$C6,$B8,$9D,$00,$03,$A9,$01,$A8,$E8,$B9,$C6,$B8
    .byte $9D,$00,$03,$A9,$01,$A8,$E8,$B9,$C6,$B8,$9D,$00,$03,$E8,$86,$2D
    .byte $60,$00,$13
SpawnPauseObject:
; called by HandlePause ($E8F6) when Start pauses: record $0C02 type 1 at object 0's position ($0840/$0850, $0870/$0880), SpawnObjectSlots1to11
    LDY #$00                    ; B8C8
    LDA #$01                    ; B8CA
    STA SpawnType               ; B8CC
    LDA #$00                    ; B8CF
    STA SpawnAction             ; B8D1
    LDA #$00                    ; B8D4
    STA SpawnAnimSet            ; B8D6
    LDA #$00                    ; B8D9
    STA SpawnAngle              ; B8DB
    LDA EVTYPosiL,Y             ; B8DE
    STA SpawnY                  ; B8E1
    LDA ObjYHi,Y                ; B8E4
    STA SpawnYHi                ; B8E7
    LDA EVTXPosiL,Y             ; B8EA
    STA SpawnX                  ; B8ED
    LDA ObjXHi,Y                ; B8F0
    STA SpawnXHi                ; B8F3
    LDA #$00                    ; B8F6
    STA SpawnHitClass           ; B8F8
    LDA #$00                    ; B8FB
    STA SpawnFlags              ; B8FD
    LDA #$FF                    ; B900
    STA SpawnHealth             ; B902
    LDA #$00                    ; B905
    STA SpawnDamage             ; B907
    LDA #$0E                    ; B90A
    STA SpawnProBank            ; B90C
    LDA #$0C                    ; B90F
    STA SpawnFrameBank          ; B911
    LDA #$62                    ; B914
    STA SpawnSpriteAttr         ; B916
    LDA #$00                    ; B919
    STA SpawnByte15             ; B91B
    LDA #$02                    ; B91E
    STA $04                     ; B920
    LDA #$0C                    ; B922
    STA $05                     ; B924
    JSR EmptyRoutineEE17        ; B926
    JSR SpawnObjectSlots1to11   ; B929
    RTS                         ; B92C
SetAutoScrollSpeed:
; wraps the camera and object Y to 32 screens, scroll speed $7E from table $B958 by $059E, $87 = $80
    LDA CameraY+1               ; B92D
    AND #$1F                    ; B92F
    STA CameraY+1               ; B931
    LDY #$00                    ; B933
B097_B935:
    LDA ObjYHi,Y                ; B935
    AND #$1F                    ; B938
    STA ObjYHi,Y                ; B93A
    INY                         ; B93D
    CPY #$10                    ; B93E
    BNE B097_B935               ; B940
    LDA #$00                    ; B942
    STA MapSpeedY               ; B944
    LDA #$00                    ; B946
    STA MapSpeedX               ; B948
    LDA #$80                    ; B94A
    STA MapScrollRequest        ; B94C
    LDY ScrollSpeedStep         ; B94E
    LDA B097_B958,Y             ; B951
    STA MapSpeedY               ; B954
    RTS                         ; B956
; data region $12F957-$12F957 (unused): bank 097 $B957: a second RTS ($60) directly after the RTS at $B956 that ends the routine before it, followed by the scroll speed table $B958; control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 090-09F gives $B957 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $B956
    .byte $60
B097_B958:
    .byte $01
; data region $12F959-$12F981 (table): scroll speed table $B958, entries 1-41 (up to the code at $B982), read by SetAutoScrollSpeed at $B951 with ScrollSpeedStep ($059E), which AddLayerDigit0 increases every 10 layers with no limit
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$02,$02,$02
; data region $12F982-$12F9A1 (unused): code: five routines $B982, $B9E1, $BA40, $BA9F, $BAFE that nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F), each filling the spawn record $0C02-$0C11 with LDA #/STA pairs (types 0-4) and spawning it; each ends in RTS at $BB5C or before the next
    .byte $A9,$00,$8D,$02,$0C,$A9,$00,$8D,$03,$0C,$A9,$00,$8D,$04,$0C,$A9
    .byte $00,$8D,$05,$0C,$A9,$90,$8D,$06,$0C,$A9,$00,$8D,$07,$0C,$A9,$68
    .byte $8D,$08,$0C,$A9,$00,$8D,$09,$0C,$A9,$03,$8D,$0A,$0C,$A9,$00,$8D
    .byte $0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9,$00,$8D,$0D,$0C,$A9
; data region $12F9BF-$12FA0A (unused): code: five routines $B982, $B9E1, $BA40, $BA9F, $BAFE that nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F), each filling the spawn record $0C02-$0C11 with LDA #/STA pairs (types 0-4) and spawning it; each ends in RTS at $BB5C or before the next
    .byte $0E,$8D,$0E,$0C,$A9,$0C,$8D,$0F,$0C,$A9,$2A,$8D,$10,$0C,$A9,$00
    .byte $8D,$11,$0C,$A9,$02,$85,$04,$A9,$0C,$85,$05,$20,$17,$EE,$20,$1D
    .byte $ED,$60,$A9,$01,$8D,$02,$0C,$A9,$00,$8D,$03,$0C,$A9,$00,$8D,$04
    .byte $0C,$A9,$00,$8D,$05,$0C,$A9,$C0,$8D,$06,$0C,$A9,$00,$8D,$07,$0C
    .byte $A9,$88,$8D,$08,$0C,$A9,$00,$8D,$09,$0C,$A9,$04,$8D,$0A,$0C,$A9
    .byte $00,$8D,$0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9,$00,$8D,$0D,$0C,$A9,$0E
    .byte $8D,$0E,$0C,$A9,$0C,$8D,$0F,$0C,$A9
; data region $12FA28-$12FA69 (unused): code: five routines $B982, $B9E1, $BA40, $BA9F, $BAFE that nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F), each filling the spawn record $0C02-$0C11 with LDA #/STA pairs (types 0-4) and spawning it; each ends in RTS at $BB5C or before the next
    .byte $2A,$8D,$10,$0C,$A9,$00,$8D,$11,$0C,$A9,$02,$85,$04,$A9,$0C,$85
    .byte $05,$20,$17,$EE,$20,$1D,$ED,$60,$A9,$02,$8D,$02,$0C,$A9,$00,$8D
    .byte $03,$0C,$A9,$00,$8D,$04,$0C,$A9,$00,$8D,$05,$0C,$A9,$C0,$8D,$06
    .byte $0C,$A9,$00,$8D,$07,$0C,$A9,$88,$8D,$08,$0C,$A9,$00,$8D,$09,$0C
    .byte $A9,$05,$8D,$0A,$0C,$A9,$00,$8D,$0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9
    .byte $00,$8D,$0D,$0C,$A9,$0E,$8D,$0E,$0C,$A9,$0C,$8D,$0F,$0C,$A9
; data region $12FA87-$12FAC8 (unused): code: five routines $B982, $B9E1, $BA40, $BA9F, $BAFE that nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F), each filling the spawn record $0C02-$0C11 with LDA #/STA pairs (types 0-4) and spawning it; each ends in RTS at $BB5C or before the next
    .byte $2A,$8D,$10,$0C,$A9,$00,$8D,$11,$0C,$A9,$02,$85,$04,$A9,$0C,$85
    .byte $05,$20,$17,$EE,$20,$1D,$ED,$60,$A9,$03,$8D,$02,$0C,$A9,$00,$8D
    .byte $03,$0C,$A9,$00,$8D,$04,$0C,$A9,$00,$8D,$05,$0C,$A9,$C0,$8D,$06
    .byte $0C,$A9,$00,$8D,$07,$0C,$A9,$88,$8D,$08,$0C,$A9,$00,$8D,$09,$0C
    .byte $A9,$06,$8D,$0A,$0C,$A9,$00,$8D,$0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9
    .byte $00,$8D,$0D,$0C,$A9,$0E,$8D,$0E,$0C,$A9,$0C,$8D,$0F,$0C,$A9
; data region $12FAE6-$12FB27 (unused): code: five routines $B982, $B9E1, $BA40, $BA9F, $BAFE that nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F), each filling the spawn record $0C02-$0C11 with LDA #/STA pairs (types 0-4) and spawning it; each ends in RTS at $BB5C or before the next
    .byte $2A,$8D,$10,$0C,$A9,$00,$8D,$11,$0C,$A9,$02,$85,$04,$A9,$0C,$85
    .byte $05,$20,$17,$EE,$20,$1D,$ED,$60,$A9,$04,$8D,$02,$0C,$A9,$00,$8D
    .byte $03,$0C,$A9,$00,$8D,$04,$0C,$A9,$00,$8D,$05,$0C,$A9,$B0,$8D,$06
    .byte $0C,$A9,$00,$8D,$07,$0C,$A9,$88,$8D,$08,$0C,$A9,$00,$8D,$09,$0C
    .byte $A9,$07,$8D,$0A,$0C,$A9,$00,$8D,$0B,$0C,$A9,$FF,$8D,$0C,$0C,$A9
    .byte $00,$8D,$0D,$0C,$A9,$0E,$8D,$0E,$0C,$A9,$0C,$8D,$0F,$0C,$A9
; data region $12FB45-$12FB5C (unused): code: five routines $B982, $B9E1, $BA40, $BA9F, $BAFE that nothing calls (no JSR/JMP operand, pointer or immediate pair for it in banks 090-09F), each filling the spawn record $0C02-$0C11 with LDA #/STA pairs (types 0-4) and spawning it; each ends in RTS at $BB5C or before the next
    .byte $42,$8D,$10,$0C,$A9,$00,$8D,$11,$0C,$A9,$02,$85,$04,$A9,$0C,$85
    .byte $05,$20,$17,$EE,$20,$1D,$ED,$60
ClearOffscreenObjects:
; ClearObject for each of objects 1-15 outside the camera's screen ($8C-$8F)
    LDX #$01                    ; BB5D
B097_BB5F:
    LDA EVTType,X               ; BB5F
    CMP #$FF                    ; BB62
    BEQ B097_BB87               ; BB64
    LDA EVTYPosiL,X             ; BB66
    SEC                         ; BB69
    SBC CameraY                 ; BB6A
    LDA ObjYHi,X                ; BB6C
    SBC CameraY+1               ; BB6F
    BEQ B097_BB77               ; BB71
    CMP #$E0                    ; BB73
    BNE B097_BB84               ; BB75
B097_BB77:
    LDA EVTXPosiL,X             ; BB77
    SEC                         ; BB7A
    SBC CameraX                 ; BB7B
    LDA ObjXHi,X                ; BB7D
    SBC CameraX+1               ; BB80
    BEQ B097_BB87               ; BB82
B097_BB84:
    JSR ClearObject             ; BB84
B097_BB87:
    INX                         ; BB87
    CPX #$10                    ; BB88
    BNE B097_BB5F               ; BB8A
    RTS                         ; BB8C
EnableStatusBarSplit:
; IRQEnable = 1, timer $D8, PPU values for the status bar below the split ($1C-$23)
    LDA #$01                    ; BB8D
    STA IRQEnable               ; BB8F
    LDA #$D8                    ; BB91
    STA PortC000Val             ; BB93
    LDA #$2C                    ; BB95
    STA IrqPpuAddrHi            ; BB97
    LDA #$00                    ; BB99
    STA IrqPpuAddrLo            ; BB9B
    LDA #$00                    ; BB9D
    STA IrqScrollX              ; BB9F
    LDA #$00                    ; BBA1
    STA IrqScrollY              ; BBA3
    LDA PPUCTRL_Shadow          ; BBA5
    AND #$FC                    ; BBA7
    ORA #$03                    ; BBA9
    STA IrqPPUCTRL              ; BBAB
    LDA PPUMASK_Shadow          ; BBAD
    AND #$EF                    ; BBAF
    STA IrqPPUMASK              ; BBB1
    RTS                         ; BBB3
DrawStatusBar:
; DrawStatusBarTiles, DrawStatusBarAttributes, DrawLayer, DrawRecord, then DrawLifeHearts over two frames
    JSR DrawStatusBarTiles      ; BBB4
    JSR DrawStatusBarAttributes ; BBB7
    JSR DrawLayer               ; BBBA
    JSR DrawRecord              ; BBBD
    LDA NMIFlag                 ; BBC0
    AND #$7F                    ; BBC2
    STA NMIFlag                 ; BBC4
    JSR WaitNMI                 ; BBC6
    JSR DrawLifeHearts          ; BBC9
    LDA NMIFlag                 ; BBCC
    AND #$7F                    ; BBCE
    STA NMIFlag                 ; BBD0
    JSR WaitNMI                 ; BBD2
    RTS                         ; BBD5
DrawStatusBarTiles:
; QueueVramRows: 3 rows of $1F tiles from $BC12 at PPU $2C00
    LDA #<B097_BC12             ; BBD6
    STA $04                     ; BBD8
    LDA #>B097_BC12             ; BBDA
    STA $05                     ; BBDC
    LDA #$00                    ; BBDE
    STA $02                     ; BBE0
    LDA #$2C                    ; BBE2
    STA $03                     ; BBE4
    LDA #$03                    ; BBE6
    STA $06                     ; BBE8
    LDA #$1F                    ; BBEA
    STA $07                     ; BBEC
    STA ScratchByte11           ; BBEE
    JSR QueueVramRows           ; BBF0
    RTS                         ; BBF3
DrawStatusBarAttributes:
; QueueVramRows: 8 attribute bytes from $BC72 at PPU $2FC0
    LDA #<B097_BC72             ; BBF4
    STA $04                     ; BBF6
    LDA #>B097_BC72             ; BBF8
    STA $05                     ; BBFA
    LDA #$C0                    ; BBFC
    STA $02                     ; BBFE
    LDA #$2F                    ; BC00
    STA $03                     ; BC02
    LDA #$01                    ; BC04
    STA $06                     ; BC06
    LDA #$08                    ; BC08
    STA $07                     ; BC0A
    STA ScratchByte11           ; BC0C
    JSR QueueVramRows           ; BC0E
    RTS                         ; BC11
B097_BC12:
; data region $12FC12-$12FC12 (table): bank 097 $BC12: first byte of the status bar tile block $BC12, whose address is loaded by LDA #$12 / LDA #$BC at $BBD6/$BBDA (executed) into $04/$05 for QueueVramRows ($BC84), which copies it with LDA ($04),Y from Y = 0 ($BCA3); the following bytes $BC13... are marked read by that copy in the recordings and are not discarded-read addresses, so the copy ran from its first byte; $BC12 itself is also the discarded read after the RTS at $BC11, so its own flag is not the evidence
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$01,$02,$03,$04,$04,$04,$04,$04,$04,$04,$04,$00,$05,$06,$07
    .byte $08,$09,$0A,$0A,$0A,$00,$0B,$0C,$0D,$0E,$0F,$10,$0A,$0A,$0A,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
B097_BC72:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
B097_BC7A:
    .byte $11,$12,$13,$14,$15,$16,$17,$18,$19,$1A
QueueVramRows:
; $06 rows of $07 bytes from ($04) to the VRAM queue at PPU ($02)
    LDA PPUCTRL_Shadow          ; BC84
    AND #$7F                    ; BC86
    STA PPUCTRL                 ; BC88
B097_BC8B:
    LDX VramQueueWrite          ; BC8B
    LDA $03                     ; BC8D
    STA VramQueue,X             ; BC8F
    INX                         ; BC92
    LDA $02                     ; BC93
    STA VramQueue,X             ; BC95
    INX                         ; BC98
    LDA $07                     ; BC99
    ORA #$40                    ; BC9B
    STA VramQueue,X             ; BC9D
    INX                         ; BCA0
B097_BCA1:
    LDY #$00                    ; BCA1
    LDA ($04),Y                 ; BCA3
    STA VramQueue,X             ; BCA5
    INX                         ; BCA8
    LDA $04                     ; BCA9
    CLC                         ; BCAB
    ADC #$01                    ; BCAC
    STA $04                     ; BCAE
    LDA $05                     ; BCB0
    ADC #$00                    ; BCB2
    STA $05                     ; BCB4
    LDA $02                     ; BCB6
    CLC                         ; BCB8
    ADC #$01                    ; BCB9
    STA $02                     ; BCBB
    LDA $03                     ; BCBD
    ADC #$00                    ; BCBF
    STA $03                     ; BCC1
    LDA $07                     ; BCC3
    SEC                         ; BCC5
    SBC #$01                    ; BCC6
    STA $07                     ; BCC8
    CMP #$FF                    ; BCCA
    BNE B097_BCA1               ; BCCC
    STX VramQueueWrite          ; BCCE
    JSR WaitVBlankStart         ; BCD0
    JSR FlushVramQueue          ; BCD3
    LDA #$00                    ; BCD6
    STA PPUSCROLL               ; BCD8
    STA PPUSCROLL               ; BCDB
    LDA $06                     ; BCDE
    SEC                         ; BCE0
    SBC #$01                    ; BCE1
    STA $06                     ; BCE3
    BEQ B097_BCEE               ; BCE5
    LDA ScratchByte11           ; BCE7
    STA $07                     ; BCE9
    JMP B097_BC8B               ; BCEB
B097_BCEE:
    LDA PPUCTRL_Shadow          ; BCEE
    STA PPUCTRL                 ; BCF0
    RTS                         ; BCF3
CountLayer:
; when the camera screen $8D changes: adds 1 to the layer digits (AddToLayerCount) and UpdateRecord
    LDA CameraY+1               ; BCF4
    CMP LastLayerScreen         ; BCF6
    BEQ B097_BD0E               ; BCF9
    LDA CameraY+1               ; BCFB
    STA LastLayerScreen         ; BCFD
    JSR ClearLayerIncrement     ; BD00
    LDA #$01                    ; BD03
    STA LayerIncrement          ; BD05
    JSR AddToLayerCount         ; BD08
    JSR UpdateRecord            ; BD0B
B097_BD0E:
    RTS                         ; BD0E
UpdateStatusBar:
; one of DrawLayer, DrawRecord, DrawLifeHearts each frame (FrameCounter & 3)
    LDA FrameCounter            ; BD0F
    AND #$03                    ; BD11
    JSR JumpTableA              ; BD13
    .word DrawLayer             ; BD16
    .word DrawRecord            ; BD18
    .word DrawLifeHearts        ; BD1A
    .word DrawLayer             ; BD1C
DrawLayer:
; three layer digits $0581/$0580/$057F to PPU $2C32 (tiles from $BC7A)
    LDX VramQueueWrite          ; BD1E
    LDA #$2C                    ; BD20
    STA VramQueue,X             ; BD22
    INX                         ; BD25
    LDA #$32                    ; BD26
    STA VramQueue,X             ; BD28
    INX                         ; BD2B
    LDA #$42                    ; BD2C
    STA VramQueue,X             ; BD2E
    INX                         ; BD31
    LDA LayerDigits+2           ; BD32
    TAY                         ; BD35
    LDA B097_BC7A,Y             ; BD36
    STA VramQueue,X             ; BD39
    LDA LayerDigits+1           ; BD3C
    TAY                         ; BD3F
    INX                         ; BD40
    LDA B097_BC7A,Y             ; BD41
    STA VramQueue,X             ; BD44
    LDA LayerDigits             ; BD47
    TAY                         ; BD4A
    INX                         ; BD4B
    LDA B097_BC7A,Y             ; BD4C
    STA VramQueue,X             ; BD4F
    INX                         ; BD52
    STX VramQueueWrite          ; BD53
    RTS                         ; BD55
DrawRecord:
; three record digits $0587/$0586/$0585 to PPU $2C3C
    LDX VramQueueWrite          ; BD56
    LDA #$2C                    ; BD58
    STA VramQueue,X             ; BD5A
    INX                         ; BD5D
    LDA #$3C                    ; BD5E
    STA VramQueue,X             ; BD60
    INX                         ; BD63
    LDA #$42                    ; BD64
    STA VramQueue,X             ; BD66
    INX                         ; BD69
    LDA RecordDigits+2          ; BD6A
    TAY                         ; BD6D
    LDA B097_BC7A,Y             ; BD6E
    STA VramQueue,X             ; BD71
    LDA RecordDigits+1          ; BD74
    TAY                         ; BD77
    INX                         ; BD78
    LDA B097_BC7A,Y             ; BD79
    STA VramQueue,X             ; BD7C
    LDA RecordDigits            ; BD7F
    TAY                         ; BD82
    INX                         ; BD83
    LDA B097_BC7A,Y             ; BD84
    STA VramQueue,X             ; BD87
    INX                         ; BD8A
    STX VramQueueWrite          ; BD8B
    RTS                         ; BD8D
DrawLifeHearts:
; eight tiles for life $0592 (table $BDED via LoadWordFromTable) to PPU $2C24
    LDX VramQueueWrite          ; BD8E
    LDA #$2C                    ; BD90
    STA VramQueue,X             ; BD92
    INX                         ; BD95
    LDA #$24                    ; BD96
    STA VramQueue,X             ; BD98
    INX                         ; BD9B
    LDA #$47                    ; BD9C
    STA VramQueue,X             ; BD9E
    INX                         ; BDA1
    LDA #<B097_BDED             ; BDA2
    STA HitCenterX              ; BDA4
    LDA #>B097_BDED             ; BDA6
    STA HitCenterX+1            ; BDA8
    LDA LifeHearts              ; BDAA
    JSR LoadWordFromTable       ; BDAD
    LDA #$00                    ; BDB0
    TAY                         ; BDB2
    LDA (HitCenterX),Y          ; BDB3
    STA VramQueue,X             ; BDB5
    INX                         ; BDB8
    INY                         ; BDB9
    LDA (HitCenterX),Y          ; BDBA
    STA VramQueue,X             ; BDBC
    INX                         ; BDBF
    INY                         ; BDC0
    LDA (HitCenterX),Y          ; BDC1
    STA VramQueue,X             ; BDC3
    INX                         ; BDC6
    INY                         ; BDC7
    LDA (HitCenterX),Y          ; BDC8
    STA VramQueue,X             ; BDCA
    INX                         ; BDCD
    INY                         ; BDCE
    LDA (HitCenterX),Y          ; BDCF
    STA VramQueue,X             ; BDD1
    INX                         ; BDD4
    INY                         ; BDD5
    LDA (HitCenterX),Y          ; BDD6
    STA VramQueue,X             ; BDD8
    INX                         ; BDDB
    INY                         ; BDDC
    LDA (HitCenterX),Y          ; BDDD
    STA VramQueue,X             ; BDDF
    INX                         ; BDE2
    INY                         ; BDE3
    LDA (HitCenterX),Y          ; BDE4
    STA VramQueue,X             ; BDE6
    INX                         ; BDE9
    STX VramQueueWrite          ; BDEA
    RTS                         ; BDEC
B097_BDED:
; data region $12FDED-$12FDED (table): bank 097 $BDED: low byte of entry 0 (word $BDFF) of the life-heart pointer table $BDED, whose address is loaded by LDA #$ED / LDA #$BD at $BDA2/$BDA6 (executed) for LoadWordFromTable ($DF31), which reads ($14),Y with Y = LifeHearts * 2 (low byte) and Y + 1 (high byte); the high byte $BDEE of entry 0 is marked read by the recordings and is not a discarded-read address, so LifeHearts = 0 occurred there; $BDED itself is also the discarded read after the RTS at $BDEC, so its own flag is not the evidence
    .addr B097_BDFF             ; BDED
    .addr B097_BE07             ; BDEF
    .addr B097_BE0F             ; BDF1
    .addr B097_BE17             ; BDF3
    .addr B097_BE1F             ; BDF5
    .addr B097_BE27             ; BDF7
    .addr B097_BE2F             ; BDF9
    .addr B097_BE37             ; BDFB
    .addr B097_BE3F             ; BDFD
B097_BDFF:
    .byte $04,$00,$00,$00,$00,$00,$00,$00
B097_BE07:
    .byte $04,$04,$00,$00,$00,$00,$00,$00
B097_BE0F:
    .byte $04,$04,$04,$00,$00,$00,$00,$00
B097_BE17:
    .byte $04,$04,$04,$04,$00,$00,$00,$00
B097_BE1F:
    .byte $04,$04,$04,$04,$04,$00,$00,$00
B097_BE27:
    .byte $04,$04,$04,$04,$04,$04,$00,$00
B097_BE2F:
    .byte $04,$04,$04,$04,$04,$04,$04,$00
B097_BE37:
    .byte $04,$04,$04,$04,$04,$04,$04,$04
B097_BE3F:
    .byte $00,$00,$00,$00,$00,$00,$00,$00
DisableStatusBarSplit:
; IRQEnable = 0
    LDA #$00                    ; BE47
    STA IRQEnable               ; BE49
    RTS                         ; BE4B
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
    .byte $00,$00,$00,$00
