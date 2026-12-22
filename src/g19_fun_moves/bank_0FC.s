; Fun Moves -- bank $0FC, file $1F8000-$1F9FFF, CPU $A000-$BFFF
; code 6551 bytes, CPU data 738, graphics 0, untouched 1196
.segment "BANK_0FC"

B0FC_A000:
    .byte $18
B0FC_A001:
    .addr B0FC_A011             ; A001
    .addr B0FC_A0F7             ; A003
    .addr B0FC_A1D1             ; A005
    .addr B0FC_A2D1             ; A007
    .addr B0FC_A3F9             ; A009
    .addr B0FC_A414             ; A00B
    .addr B0FC_A45B             ; A00D
; data region $1F800F-$1F8010 (table): bank 0FC: entry 7 ($A50E, the pause object that SpawnPauseObject $B8CD spawns) of the object type table at $A001 (8 words up to the first group table at $A011), read by EVTCVTFun $E95B with EVTType * 2
    .addr B0FC_A50E             ; A00F
B0FC_A011:
    .addr B0FC_A013             ; A011
B0FC_A013:
    .addr B0FC_A015             ; A013
B0FC_A015:
    .addr B0FC_A019             ; A015
; data region $1F8017-$1F8018 (table): bank 0FC: entry 1 ($A0DA) of type 0's action table $A015 (2 words up to its first action record $A019), read by EVTCVTFun $E9AD with EVTAction * 2
    .addr B0FC_A0DA             ; A017
B0FC_A019:
    .addr B0FC_A025             ; A019
    .byte $10,$02,$00,$00,$00,$00,$00,$01
; data region $1F8023-$1F8024 (unused): bank 0FC $A023-$A024: two frame numbers $FF after the 2-entry frame list ($00, $01 at $A021) of type 0's action record $A019 (frame count 2) and before its handler $A025; EVTActFun reads entries below ObjAnimFrames only, and every entry to action 0 resets the frame index (EVTCVTFun keeps it only with EVTConvert bit 4: spawn stores $80 at $EDF6-$EDF8, the action-1 handler stores AND #$8F / ORA #$80 at $A0EF-$A0F1, and ORA #$10 occurs only at $A29B/$A3BA in the handlers of types 2 and 3), so they are never read; no pointer word or immediate pair gives $A023
    .byte $FF,$FF
B0FC_A025:
    LDA PauseState              ; A025
    BEQ B0FC_A039               ; A027
    LDA #$01                    ; A029
    STA EVTAction,X             ; A02B
    LDA EVTConvert,X            ; A02E
    AND #$8F                    ; A031
    ORA #$80                    ; A033
    STA EVTConvert,X            ; A035
    RTS                         ; A038
B0FC_A039:
    LDA PadPressed              ; A039
    AND #$08                    ; A03B
    BEQ B0FC_A05B               ; A03D
    LDA EVTYPosiL               ; A03F
    CMP #$40                    ; A042
    BEQ B0FC_A05B               ; A044
    LDA EVTYPosiL               ; A046
    SEC                         ; A049
    SBC #$18                    ; A04A
    STA EVTYPosiL               ; A04C
    LDA ObjYHi                  ; A04F
    SBC #$00                    ; A052
    STA ObjYHi                  ; A054
    DEC CursorRow               ; A057
    RTS                         ; A05A
B0FC_A05B:
    LDA PadPressed              ; A05B
    AND #$04                    ; A05D
    BEQ B0FC_A07D               ; A05F
    LDA EVTYPosiL               ; A061
    CMP #$D0                    ; A064
    BEQ B0FC_A07D               ; A066
    LDA EVTYPosiL               ; A068
    CLC                         ; A06B
    ADC #$18                    ; A06C
    STA EVTYPosiL               ; A06E
    LDA ObjYHi                  ; A071
    ADC #$00                    ; A074
    STA ObjYHi                  ; A076
    INC CursorRow               ; A079
    RTS                         ; A07C
B0FC_A07D:
    LDA PadPressed              ; A07D
    AND #$01                    ; A07F
    BEQ B0FC_A09F               ; A081
    LDA EVTXPosiL               ; A083
    CMP #$E0                    ; A086
    BEQ B0FC_A09F               ; A088
    LDA EVTXPosiL               ; A08A
    CLC                         ; A08D
    ADC #$18                    ; A08E
    STA EVTXPosiL               ; A090
    LDA ObjXHi                  ; A093
    ADC #$00                    ; A096
    STA ObjXHi                  ; A098
    INC CursorCol               ; A09B
    RTS                         ; A09E
B0FC_A09F:
    LDA PadPressed              ; A09F
    AND #$02                    ; A0A1
    BEQ B0FC_A0C1               ; A0A3
    LDA EVTXPosiL               ; A0A5
    CMP #$50                    ; A0A8
    BEQ B0FC_A0C1               ; A0AA
    LDA EVTXPosiL               ; A0AC
    SEC                         ; A0AF
    SBC #$18                    ; A0B0
    STA EVTXPosiL               ; A0B2
    LDA ObjXHi                  ; A0B5
    SBC #$00                    ; A0B8
    STA ObjXHi                  ; A0BA
    DEC CursorCol               ; A0BD
    RTS                         ; A0C0
B0FC_A0C1:
    LDA PadPressed              ; A0C1
    AND #$80                    ; A0C3
    BEQ B0FC_A0D9               ; A0C5
    LDA SwapBusy                ; A0C7
    BNE B0FC_A0D9               ; A0CA
    LDA #$1C                    ; A0CC
    STA SndRequest              ; A0CE
    LDA PieceGrabbed            ; A0D1
    EOR #$01                    ; A0D4
    STA PieceGrabbed            ; A0D6
B0FC_A0D9:
    RTS                         ; A0D9
B0FC_A0DA:
; data region $1F80DA-$1F80DA (table): bank 0FC $A0DA: the low byte of the handler address ($A0E3) that starts the record of object type 0, action 1 (action table word at $A017); the next line holds the rest of the record. EVTCVTFun reads it by LDA ($04),Y at $E9B8 with Y = 0. No recording used this action: the byte's only read flag is the dummy read after the RTS at $A0D9
    .addr B0FC_A0E3             ; A0DA
    .byte $10,$01,$00,$00,$00,$00,$FF
B0FC_A0E3:
; data region $1F80E3-$1F80F6 (code): bank 0FC: handler $A0E3 of action record $A0DA (word at +0), run through EVTRunFun's JMP ($0004); decodes to LDA $3F / BNE / ... / RTS at $A0F6
    LDA PauseState              ; A0E3
    BNE B0FC_A0F6               ; A0E5
    LDA #$00                    ; A0E7
    STA EVTAction,X             ; A0E9
    LDA EVTConvert,X            ; A0EC
    AND #$8F                    ; A0EF
    ORA #$80                    ; A0F1
    STA EVTConvert,X            ; A0F3
B0FC_A0F6:
    RTS                         ; A0F6
B0FC_A0F7:
    .addr B0FC_A0F9             ; A0F7
B0FC_A0F9:
    .addr B0FC_A0FB             ; A0F9
B0FC_A0FB:
    .addr B0FC_A0FF             ; A0FB
    .addr B0FC_A167             ; A0FD
B0FC_A0FF:
    .addr B0FC_A108             ; A0FF
B0FC_A101:
    .byte $10
B0FC_A102:
    .byte $01,$00,$00,$00,$00,$FF
B0FC_A108:
    LDA PieceGrabbed            ; A108
    BEQ B0FC_A166               ; A10B
    LDY #$00                    ; A10D
    LDA EVTYPosiL,Y             ; A10F
    STA EVTYPosiL,X             ; A112
    STA FirstTargetY            ; A115
    LDA EVTXPosiL,Y             ; A118
    STA EVTXPosiL,X             ; A11B
    STA FirstTargetX            ; A11E
    LDA CursorRow               ; A121
    STA RowCountdown            ; A124
B0FC_A127:
    LDA RowCountdown            ; A127
    BEQ B0FC_A13B               ; A12A
    LDA CellCalc                ; A12C
    CLC                         ; A12F
    ADC #$07                    ; A130
    STA CellCalc                ; A132
    DEC RowCountdown            ; A135
    JMP B0FC_A127               ; A138
B0FC_A13B:
    LDA CellCalc                ; A13B
    CLC                         ; A13E
    ADC CursorCol               ; A13F
    STA CellCalc                ; A142
    STA FirstCell               ; A145
    LDA FirstCell               ; A148
    TAY                         ; A14B
    LDA Board,Y                 ; A14C
    STA FirstPiece              ; A14F
    LDA #$00                    ; A152
    STA CellCalc                ; A154
    LDA #$01                    ; A157
    STA EVTAction,X             ; A159
    LDA EVTConvert,X            ; A15C
    AND #$8F                    ; A15F
    ORA #$80                    ; A161
    STA EVTConvert,X            ; A163
B0FC_A166:
    RTS                         ; A166
B0FC_A167:
; data region $1F8167-$1F8167 (table): bank 0FC $A167: the low byte of the handler address ($A170) that starts the record of object type 1, action 1 (action table word at $A0FD). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9B8, $E9BE, $E9C4 and $E9CA with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A168-$A16A), which that code reaches only after loading byte 0 through the same pointer, so $A167 was read. Its own read flag is also the dummy read after the RTS at $A166
    .addr B0FC_A170             ; A167
    .byte $10,$01,$00,$00,$00,$00,$00
B0FC_A170:
    LDA PieceGrabbed            ; A170
    BNE B0FC_A1D0               ; A173
    LDA #$01                    ; A175
    STA SwapBusy                ; A177
    LDY #$00                    ; A17A
    LDA EVTYPosiL,Y             ; A17C
    STA SecondTargetY           ; A17F
    LDA EVTXPosiL,Y             ; A182
    STA SecondTargetX           ; A185
    LDA CursorRow               ; A188
    STA RowCountdown            ; A18B
B0FC_A18E:
    LDA RowCountdown            ; A18E
    BEQ B0FC_A1A2               ; A191
    LDA CellCalc                ; A193
    CLC                         ; A196
    ADC #$07                    ; A197
    STA CellCalc                ; A199
    DEC RowCountdown            ; A19C
    JMP B0FC_A18E               ; A19F
B0FC_A1A2:
    LDA CellCalc                ; A1A2
    CLC                         ; A1A5
    ADC CursorCol               ; A1A6
    STA CellCalc                ; A1A9
    STA SecondCell              ; A1AC
    LDA SecondCell              ; A1AF
    TAY                         ; A1B2
    LDA Board,Y                 ; A1B3
    STA SecondPiece             ; A1B6
    JSR TrySwapCells            ; A1B9
    LDA #$00                    ; A1BC
    STA CellCalc                ; A1BE
    LDA #$00                    ; A1C1
    STA EVTAction,X             ; A1C3
    LDA EVTConvert,X            ; A1C6
    AND #$8F                    ; A1C9
    ORA #$80                    ; A1CB
    STA EVTConvert,X            ; A1CD
B0FC_A1D0:
    RTS                         ; A1D0
B0FC_A1D1:
; data region $1F81D1-$1F81D1 (table): bank 0FC $A1D1: the low byte of the first word ($A1D3, animation-set group 0) of object type 2's table, which the type table word at $A005 points to. EVTCVTFun reads it by LDA ($02),Y at $E986 with Y = 0 and the high byte $A1D2 by LDA ($02),Y at $E98B with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A1D2 only as the second byte of this word); recordings read $A1D2, so the load before it read $A1D1. Its own read flag is also the dummy read after the RTS at $A1D0
    .addr B0FC_A1D3             ; A1D1
B0FC_A1D3:
    .addr B0FC_A1D5             ; A1D3
B0FC_A1D5:
    .addr B0FC_A1D9             ; A1D5
    .addr B0FC_A219             ; A1D7
B0FC_A1D9:
    .addr B0FC_A1E2             ; A1D9
    .byte $10,$01,$00,$00,$00,$00,$FF
B0FC_A1E2:
    LDA FirstPieceMoving        ; A1E2
    BEQ B0FC_A218               ; A1E5
    LDA FirstPiece              ; A1E7
    STA SwapPiece1              ; A1EA
    LDA FirstTargetY            ; A1ED
    STA EVTYPosiL,X             ; A1F0
    LDA FirstTargetX            ; A1F3
    STA EVTXPosiL,X             ; A1F6
    LDA #$F0                    ; A1F9
    STA BlockSrcOffset          ; A1FB
    LDA #$0B                    ; A1FE
    STA BlockSrcOffset+1        ; A200
    LDA FirstCell               ; A203
    JSR QueueBoardCellBlock     ; A206
    LDA #$01                    ; A209
    STA EVTAction,X             ; A20B
    LDA EVTConvert,X            ; A20E
    AND #$8F                    ; A211
    ORA #$80                    ; A213
    STA EVTConvert,X            ; A215
B0FC_A218:
    RTS                         ; A218
B0FC_A219:
; data region $1F8219-$1F8219 (table): bank 0FC $A219: the low byte of the handler address ($A234) that starts the record of object type 2, action 1 (action table word at $A1D7). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9B8, $E9BE, $E9C4 and $E9CA with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A21A-$A21C), which that code reaches only after loading byte 0 through the same pointer, so $A219 was read. Its own read flag is also the dummy read after the RTS at $A218
    .addr B0FC_A234             ; A219
    .byte $10,$01,$00,$00,$00,$00,$0F,$10,$11,$12,$13,$14,$1B,$1C,$1D,$1E
    .byte $1F,$20,$27,$28,$29,$2A,$2B,$2C
; data region $1F8233-$1F8233 (table): bank 0FC: entry 18 ($FF, no sprite) of the frame list $A221 of action record $A219 (19 entries: 6 pieces x 3 piece sets, then $FF), read by EVTActFun at ObjAnimFrame, which the handler at $A2AA sets to SwapPiece1 (+6 or +12 by PieceSet); SwapPiece1 = $12 (MatchPending, $A2A5) with PieceSet 0 selects this entry
    .byte $FF
B0FC_A234:
    LDA EVTYPosiL,X             ; A234
    CMP SecondTargetY           ; A237
    BNE B0FC_A28F               ; A23A
    LDA EVTXPosiL,X             ; A23C
    CMP SecondTargetX           ; A23F
    BNE B0FC_A28F               ; A242
    LDA SwapUndone              ; A244
    BEQ B0FC_A27B               ; A247
    LDA #$00                    ; A249
    STA SwapBusy                ; A24B
B0FC_A24E:
    LDA #$00                    ; A24E
    STA FirstMoveDir            ; A250
    STA FirstPieceMoving        ; A253
    JSR StopObjectMotion        ; A256
    LDA FirstCell               ; A259
    TAY                         ; A25C
    LDA Board,Y                 ; A25D
    ASL A                       ; A260
    TAY                         ; A261
    JSR GetPieceTileOffset      ; A262
    LDA FirstCell               ; A265
    JSR QueueBoardCellBlock     ; A268
    LDA #$00                    ; A26B
    STA EVTAction,X             ; A26D
    LDA EVTConvert,X            ; A270
    AND #$8F                    ; A273
    ORA #$80                    ; A275
    STA EVTConvert,X            ; A277
    RTS                         ; A27A
B0FC_A27B:
    LDA RowMatches              ; A27B
    CMP #$FF                    ; A27E
    BNE B0FC_A28C               ; A280
    LDA ColMatches              ; A282
    CMP #$FF                    ; A285
    BNE B0FC_A28C               ; A287
    JMP B0FC_A28F               ; A289
B0FC_A28C:
    JMP B0FC_A24E               ; A28C
B0FC_A28F:
    LDA FirstMoveDir            ; A28F
    STA MoveDirBits             ; A292
    JSR SetObjectSpeedFromDirection; A295
    LDA EVTConvert,X            ; A298
    ORA #$10                    ; A29B
    STA EVTConvert,X            ; A29D
    LDA MatchPending            ; A2A0
    BEQ B0FC_A2AA               ; A2A3
    LDA #$12                    ; A2A5
    STA SwapPiece1              ; A2A7
B0FC_A2AA:
    LDA PieceSet                ; A2AA
    BNE B0FC_A2B6               ; A2AD
    LDA SwapPiece1              ; A2AF
    STA ObjAnimFrame,X          ; A2B2
    RTS                         ; A2B5
B0FC_A2B6:
    LDA PieceSet                ; A2B6
    CMP #$01                    ; A2B9
    BNE B0FC_A2C7               ; A2BB
    LDA SwapPiece1              ; A2BD
    CLC                         ; A2C0
    ADC #$06                    ; A2C1
    STA ObjAnimFrame,X          ; A2C3
    RTS                         ; A2C6
B0FC_A2C7:
    LDA SwapPiece1              ; A2C7
    CLC                         ; A2CA
    ADC #$0C                    ; A2CB
    STA ObjAnimFrame,X          ; A2CD
    RTS                         ; A2D0
B0FC_A2D1:
; data region $1F82D1-$1F82D1 (table): bank 0FC $A2D1: the low byte of the first word ($A2D3, animation-set group 0) of object type 3's table, which the type table word at $A007 points to. EVTCVTFun reads it by LDA ($02),Y at $E986 with Y = 0 and the high byte $A2D2 by LDA ($02),Y at $E98B with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A2D2 only as the second byte of this word); recordings read $A2D2, so the load before it read $A2D1. Its own read flag is also the dummy read after the RTS at $A2D0
    .addr B0FC_A2D3             ; A2D1
B0FC_A2D3:
    .addr B0FC_A2D5             ; A2D3
B0FC_A2D5:
    .addr B0FC_A2D9             ; A2D5
    .addr B0FC_A357             ; A2D7
B0FC_A2D9:
    .addr B0FC_A2E2             ; A2D9
    .byte $10,$01,$00,$00,$00,$00,$FF
B0FC_A2E2:
    LDA SecondPieceMoving       ; A2E2
    BEQ B0FC_A324               ; A2E5
    LDA $5200                   ; A2E7
    LDA SecondPiece             ; A2EA
    STA SwapPiece2              ; A2ED
    LDA SecondTargetY           ; A2F0
    STA EVTYPosiL,X             ; A2F3
    LDA SecondTargetX           ; A2F6
    STA EVTXPosiL,X             ; A2F9
    LDA #$F0                    ; A2FC
    STA BlockSrcOffset          ; A2FE
    LDA #$0B                    ; A301
    STA BlockSrcOffset+1        ; A303
    LDA SecondCell              ; A306
    JSR QueueBoardCellBlock     ; A309
    LDA #$00                    ; A30C
    STA ObjYHi,X                ; A30E
    STA ObjXHi,X                ; A311
    LDA #$01                    ; A314
    STA EVTAction,X             ; A316
    LDA EVTConvert,X            ; A319
    AND #$8F                    ; A31C
    ORA #$80                    ; A31E
    STA EVTConvert,X            ; A320
    RTS                         ; A323
B0FC_A324:
    LDA MatchPending            ; A324
    BEQ B0FC_A33E               ; A327
    JSR ListCellsAboveMatches   ; A329
    LDA #$00                    ; A32C
    STA MatchFrame              ; A32E
    LDA #$12                    ; A331
    STA SndRequest              ; A333
    LDA #$01                    ; A336
    STA PlayPhase               ; A338
    JSR DrawMatchFrame          ; A33B
B0FC_A33E:
    LDA FlashRunning            ; A33E
    BEQ B0FC_A356               ; A341
    INC MatchFrame              ; A343
    JSR DrawMatchFrame          ; A346
    LDA MatchFrame              ; A349
    CMP #$0A                    ; A34C
    BCC B0FC_A356               ; A34E
    JSR RefillMatchedCells      ; A350
    JSR RedrawMatchedCells      ; A353
B0FC_A356:
    RTS                         ; A356
B0FC_A357:
; data region $1F8357-$1F8357 (table): bank 0FC $A357: the low byte of the handler address ($A372) that starts the record of object type 3, action 1 (action table word at $A2D7). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E9B8, $E9BE, $E9C4 and $E9CA with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A358-$A35A), which that code reaches only after loading byte 0 through the same pointer, so $A357 was read. Its own read flag is also the dummy read after the RTS at $A356
    .addr B0FC_A372             ; A357
    .byte $10,$01,$00,$00,$00,$00,$15,$16,$17,$18,$19,$1A,$21,$22,$23,$24
    .byte $25,$26,$2D,$2E,$2F,$30,$31
; data region $1F8370-$1F8371 (table): bank 0FC: entries 17-18 of the frame list $A35F of action record $A357 (19 entries: 6 pieces x 3 piece sets, then $FF), read by EVTActFun at ObjAnimFrame, which the handler at $A3D2-$A3F5 sets from the piece number +0/+6/+12 by PieceSet
    .byte $32,$FF
B0FC_A372:
    LDA EVTYPosiL,X             ; A372
    CMP FirstTargetY            ; A375
    BNE B0FC_A3AE               ; A378
    LDA EVTXPosiL,X             ; A37A
    CMP FirstTargetX            ; A37D
    BNE B0FC_A3AE               ; A380
    LDA SwapUndone              ; A382
    BEQ B0FC_A38B               ; A385
    JSR EndSwapMove             ; A387
    RTS                         ; A38A
B0FC_A38B:
    LDA $5000                   ; A38B
    LDA RowMatches              ; A38E
    CMP #$FF                    ; A391
    BNE B0FC_A3A2               ; A393
    LDA ColMatches              ; A395
    CMP #$FF                    ; A398
    BNE B0FC_A3A2               ; A39A
    JSR UndoSwap                ; A39C
    JMP B0FC_A3AE               ; A39F
B0FC_A3A2:
    INC MatchedMoves            ; A3A2
    LDA #$01                    ; A3A5
    STA MatchPending            ; A3A7
    JSR EndSwapMove             ; A3AA
    RTS                         ; A3AD
B0FC_A3AE:
    LDA SecondMoveDir           ; A3AE
    STA MoveDirBits             ; A3B1
    JSR SetObjectSpeedFromDirection; A3B4
    LDA EVTConvert,X            ; A3B7
    ORA #$10                    ; A3BA
    STA EVTConvert,X            ; A3BC
    JSR CheckSwapArrived        ; A3BF
    LDA SwapArrived             ; A3C2
    BNE B0FC_A3CC               ; A3C5
    LDA MatchPending            ; A3C7
    BEQ B0FC_A3D2               ; A3CA
B0FC_A3CC:
    LDA #$12                    ; A3CC
    STA SwapPiece2              ; A3CE
    RTS                         ; A3D1
B0FC_A3D2:
    LDA PieceSet                ; A3D2
    BNE B0FC_A3DE               ; A3D5
    LDA SwapPiece2              ; A3D7
    STA ObjAnimFrame,X          ; A3DA
    RTS                         ; A3DD
B0FC_A3DE:
    LDA PieceSet                ; A3DE
    CMP #$01                    ; A3E1
    BNE B0FC_A3EF               ; A3E3
    LDA SwapPiece2              ; A3E5
    CLC                         ; A3E8
    ADC #$06                    ; A3E9
    STA ObjAnimFrame,X          ; A3EB
    RTS                         ; A3EE
B0FC_A3EF:
    LDA SwapPiece2              ; A3EF
    CLC                         ; A3F2
    ADC #$0C                    ; A3F3
    STA ObjAnimFrame,X          ; A3F5
    RTS                         ; A3F8
B0FC_A3F9:
; data region $1F83F9-$1F83F9 (table): bank 0FC $A3F9: the low byte of the first word ($A3FB, animation-set group 0) of object type 4's table, which the type table word at $A009 points to. EVTCVTFun reads it by LDA ($02),Y at $E986 with Y = 0 and the high byte $A3FA by LDA ($02),Y at $E98B with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A3FA only as the second byte of this word); recordings read $A3FA, so the load before it read $A3F9. Its own read flag is also the dummy read after the RTS at $A3F8
    .addr B0FC_A3FB             ; A3F9
B0FC_A3FB:
    .addr B0FC_A3FD             ; A3FB
B0FC_A3FD:
    .addr B0FC_A3FF             ; A3FD
B0FC_A3FF:
    .addr B0FC_A408             ; A3FF
    .byte $10,$01,$00,$00,$00,$00,$02
B0FC_A408:
    LDA EVTSpeed,X              ; A408
    ORA #$80                    ; A40B
    STA EVTSpeed,X              ; A40D
    JSR StepWanderPosition      ; A410
    RTS                         ; A413
B0FC_A414:
; data region $1F8414-$1F8414 (table): bank 0FC $A414: the low byte of the first word ($A416, animation-set group 0) of object type 5's table, which the type table word at $A00B points to. EVTCVTFun reads it by LDA ($02),Y at $E986 with Y = 0 and the high byte $A415 by LDA ($02),Y at $E98B with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A415 only as the second byte of this word); recordings read $A415, so the load before it read $A414. Its own read flag is also the dummy read after the RTS at $A413
    .addr B0FC_A416             ; A414
B0FC_A416:
    .addr B0FC_A418             ; A416
B0FC_A418:
    .addr B0FC_A41A             ; A418
B0FC_A41A:
    .addr B0FC_A423             ; A41A
    .byte $10,$01,$00,$00,$00,$00,$03
B0FC_A423:
    LDA PadPressed              ; A423
    AND #$04                    ; A425
    BEQ B0FC_A433               ; A427
    LDA TitleChoice             ; A429
    CMP #$02                    ; A42C
    BCS B0FC_A433               ; A42E
    INC TitleChoice             ; A430
B0FC_A433:
    LDA PadPressed              ; A433
    AND #$08                    ; A435
    BEQ B0FC_A441               ; A437
    LDA TitleChoice             ; A439
    BEQ B0FC_A441               ; A43C
    DEC TitleChoice             ; A43E
B0FC_A441:
    LDA EVTSpeed,X              ; A441
    ORA #$80                    ; A444
    STA EVTSpeed,X              ; A446
    LDA TitleChoice             ; A449
    ASL A                       ; A44C
    TAY                         ; A44D
    LDA B0FC_AC96,Y             ; A44E
    STA EVTDispX,X              ; A451
    LDA B0FC_AC97,Y             ; A454
    STA EVTDispY,X              ; A457
    RTS                         ; A45A
B0FC_A45B:
; data region $1F845B-$1F845B (table): bank 0FC $A45B: the low byte of the first word ($A45D, animation-set group 0) of object type 6's table, which the type table word at $A00D points to. EVTCVTFun reads it by LDA ($02),Y at $E986 with Y = 0 and the high byte $A45C by LDA ($02),Y at $E98B with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A45C only as the second byte of this word); recordings read $A45C, so the load before it read $A45B. Its own read flag is also the dummy read after the RTS at $A45A
    .addr B0FC_A45D             ; A45B
B0FC_A45D:
    .addr B0FC_A45F             ; A45D
B0FC_A45F:
    .addr B0FC_A461             ; A45F
B0FC_A461:
    .addr B0FC_A47B             ; A461
    .byte $18,$02,$00,$00,$00,$00
B0FC_A469:
    .byte $33,$34
B0FC_A46B:
    .byte $44,$45
B0FC_A46D:
    .byte $37,$38
B0FC_A46F:
; data region $1F846F-$1F847A (table): bank 0FC: 2-frame lists $A46F-$A47A for action record $A461: its handler $A47B points ObjAnimList at $A469/$A46B/$A46D (PlayPhase 0), $A46F/$A471/$A473 (PlayPhase 1, immediate pairs at $A497, $A4CB, $A4F8) or $A475/$A477/$A479 (PlayPhase 2, $A4A2, $A4D6, $A503) by PieceSet; EVTActFun reads 2 frames (count +3 = 2)
    .byte $36,$3C
B0FC_A471:
    .byte $47,$4A
B0FC_A473:
    .byte $3A,$3B
B0FC_A475:
    .byte $3D,$3D
B0FC_A477:
    .byte $43,$3D
B0FC_A479:
    .byte $40,$3D
B0FC_A47B:
    LDA PieceSet                ; A47B
    BNE B0FC_A4AD               ; A47E
    LDA PlayPhase               ; A480
    BNE B0FC_A490               ; A483
    LDA #<B0FC_A469             ; A485
    STA ObjAnimListLo,X         ; A487
    LDA #>B0FC_A469             ; A48A
    STA ObjAnimListHi,X         ; A48C
    RTS                         ; A48F
B0FC_A490:
    LDA PlayPhase               ; A490
    CMP #$01                    ; A493
    BNE B0FC_A4A2               ; A495
    LDA #<B0FC_A46F             ; A497
    STA ObjAnimListLo,X         ; A499
    LDA #>B0FC_A46F             ; A49C
    STA ObjAnimListHi,X         ; A49E
    RTS                         ; A4A1
B0FC_A4A2:
    LDA #<B0FC_A475             ; A4A2
    STA ObjAnimListLo,X         ; A4A4
    LDA #>B0FC_A475             ; A4A7
    STA ObjAnimListHi,X         ; A4A9
    RTS                         ; A4AC
B0FC_A4AD:
    LDA PieceSet                ; A4AD
    CMP #$01                    ; A4B0
    BNE B0FC_A4E1               ; A4B2
    LDA PlayPhase               ; A4B4
    BNE B0FC_A4C4               ; A4B7
    LDA #<B0FC_A46B             ; A4B9
    STA ObjAnimListLo,X         ; A4BB
    LDA #>B0FC_A46B             ; A4BE
    STA ObjAnimListHi,X         ; A4C0
    RTS                         ; A4C3
B0FC_A4C4:
    LDA PlayPhase               ; A4C4
    CMP #$01                    ; A4C7
    BNE B0FC_A4D6               ; A4C9
    LDA #<B0FC_A471             ; A4CB
    STA ObjAnimListLo,X         ; A4CD
    LDA #>B0FC_A471             ; A4D0
    STA ObjAnimListHi,X         ; A4D2
    RTS                         ; A4D5
B0FC_A4D6:
    LDA #<B0FC_A477             ; A4D6
    STA ObjAnimListLo,X         ; A4D8
    LDA #>B0FC_A477             ; A4DB
    STA ObjAnimListHi,X         ; A4DD
    RTS                         ; A4E0
B0FC_A4E1:
    LDA PlayPhase               ; A4E1
    BNE B0FC_A4F1               ; A4E4
    LDA #<B0FC_A46D             ; A4E6
    STA ObjAnimListLo,X         ; A4E8
    LDA #>B0FC_A46D             ; A4EB
    STA ObjAnimListHi,X         ; A4ED
    RTS                         ; A4F0
B0FC_A4F1:
    LDA PlayPhase               ; A4F1
    CMP #$01                    ; A4F4
    BNE B0FC_A503               ; A4F6
    LDA #<B0FC_A473             ; A4F8
    STA ObjAnimListLo,X         ; A4FA
    LDA #>B0FC_A473             ; A4FD
; data region $1F84FF-$1F8502 (code): code that decoded code at $A4FD (bank 0FC) branches, falls or calls into; not decoded by disasm.py
    STA ObjAnimListHi,X         ; A4FF
    RTS                         ; A502
B0FC_A503:
    LDA #<B0FC_A479             ; A503
    STA ObjAnimListLo,X         ; A505
    LDA #>B0FC_A479             ; A508
    STA ObjAnimListHi,X         ; A50A
    RTS                         ; A50D
B0FC_A50E:
; data region $1F850E-$1F851C (table): bank 0FC: object type 7 (the pause object spawned by SpawnPauseObject $B8CD): group table $A50E -> set table $A510 -> action table $A512 -> action record $A514 (handler $A51D, ticks $80, 1 frame), read by EVTCVTFun $E94F, SetObjectSpeed and EVTActFun
    .addr B0FC_A510             ; A50E
B0FC_A510:
    .addr B0FC_A512             ; A510
B0FC_A512:
    .addr B0FC_A514             ; A512
B0FC_A514:
    .addr B0FC_A51D             ; A514
    .byte $80,$01,$00,$00,$00,$00,$4B
B0FC_A51D:
; data region $1F851D-$1F853F (code): bank 0FC: handler $A51D of the pause object's action record $A514, run through EVTRunFun's JMP ($0004): checks PauseState $3F, ClearObject, places the object at $88/$98 and sets $3F = $80; ends RTS at $A53F
    LDA PauseState              ; A51D
    BNE B0FC_A525               ; A51F
    JSR ClearObject             ; A521
    RTS                         ; A524
B0FC_A525:
    LDA #$80                    ; A525
    STA EVTSpeed,X              ; A527
    LDA #$88                    ; A52A
    STA EVTDispY,X              ; A52C
    LDA #$98                    ; A52F
    STA EVTDispX,X              ; A531
    LDA ObjFrame,X              ; A534
    CMP #$FF                    ; A537
    BEQ B0FC_A53F               ; A539
    LDA #$80                    ; A53B
    STA PauseState              ; A53D
B0FC_A53F:
    RTS                         ; A53F
B0FC_A540:
    LDA #$00                    ; A540
    STA SwapBusy                ; A542
    RTS                         ; A545
TrySwapCells:
; board cells $0572 and $0579: if they differ by 7 (vertical) or 1 (horizontal), sets the move directions $0589/$057C and SwapBoardCells, else $05AD = 0
    LDA #$00                    ; A546
    STA SwapUndone              ; A548
    LDA FirstCell               ; A54B
    CMP CellCalc                ; A54E
    BEQ B0FC_A540               ; A551
    BCC B0FC_A56A               ; A553
    LDA FirstCell               ; A555
    SEC                         ; A558
    SBC CellCalc                ; A559
    CMP #$07                    ; A55C
    BEQ B0FC_A57F               ; A55E
    CMP #$01                    ; A560
    BEQ B0FC_A58D               ; A562
    LDA #$00                    ; A564
    STA SwapBusy                ; A566
    RTS                         ; A569
B0FC_A56A:
    LDA CellCalc                ; A56A
    SEC                         ; A56D
    SBC FirstCell               ; A56E
    CMP #$07                    ; A571
    BEQ B0FC_A59B               ; A573
    CMP #$01                    ; A575
    BEQ B0FC_A5A9               ; A577
    LDA #$00                    ; A579
    STA SwapBusy                ; A57B
    RTS                         ; A57E
B0FC_A57F:
    LDA #$04                    ; A57F
    STA SecondMoveDir           ; A581
    LDA #$08                    ; A584
    STA FirstMoveDir            ; A586
    JSR SwapBoardCells          ; A589
    RTS                         ; A58C
B0FC_A58D:
    LDA #$01                    ; A58D
    STA SecondMoveDir           ; A58F
    LDA #$02                    ; A592
    STA FirstMoveDir            ; A594
    JSR SwapBoardCells          ; A597
    RTS                         ; A59A
B0FC_A59B:
    LDA #$08                    ; A59B
    STA SecondMoveDir           ; A59D
    LDA #$04                    ; A5A0
    STA FirstMoveDir            ; A5A2
    JSR SwapBoardCells          ; A5A5
    RTS                         ; A5A8
B0FC_A5A9:
    LDA #$02                    ; A5A9
    STA SecondMoveDir           ; A5AB
    LDA #$01                    ; A5AE
    STA FirstMoveDir            ; A5B0
    JSR SwapBoardCells          ; A5B3
    RTS                         ; A5B6
SwapBoardCells:
; $067A = $067B = 1; board $05BF[$0572] = $057A and $05BF[$0579] = $0571, then FindMatches
    LDA #$01                    ; A5B7
    STA FirstPieceMoving        ; A5B9
    STA SecondPieceMoving       ; A5BC
    LDA FirstCell               ; A5BF
    TAY                         ; A5C2
    LDA SecondPiece             ; A5C3
    STA Board,Y                 ; A5C6
    LDA CellCalc                ; A5C9
    TAY                         ; A5CC
    LDA FirstPiece              ; A5CD
    STA Board,Y                 ; A5D0
    JSR FindMatches             ; A5D3
    RTS                         ; A5D6
SetObjectSpeedFromDirection:
; direction bits $058A: bit 3 / bit 2 set the Y speed bytes $0910-$0930 negative / positive, bit 1 / bit 0 the X speed bytes $0940-$0960
    LDA MoveDirBits             ; A5D7
    AND #$08                    ; A5DA
    BEQ B0FC_A5EC               ; A5DC
    LDA #$FF                    ; A5DE
    STA ObjSpeedYFrac,X         ; A5E0
    STA ObjSpeedYHi,X           ; A5E3
    LDA #$FE                    ; A5E6
    STA ObjSpeedYLo,X           ; A5E8
    RTS                         ; A5EB
B0FC_A5EC:
    LDA MoveDirBits             ; A5EC
    AND #$04                    ; A5EF
    BEQ B0FC_A601               ; A5F1
    LDA #$00                    ; A5F3
    STA ObjSpeedYFrac,X         ; A5F5
    STA ObjSpeedYHi,X           ; A5F8
    LDA #$01                    ; A5FB
    STA ObjSpeedYLo,X           ; A5FD
    RTS                         ; A600
B0FC_A601:
    LDA MoveDirBits             ; A601
    AND #$02                    ; A604
    BEQ B0FC_A616               ; A606
    LDA #$FF                    ; A608
    STA ObjSpeedXFrac,X         ; A60A
    STA ObjSpeedXHi,X           ; A60D
    LDA #$FE                    ; A610
    STA ObjSpeedXLo,X           ; A612
    RTS                         ; A615
B0FC_A616:
    LDA MoveDirBits             ; A616
    AND #$01                    ; A619
    BEQ B0FC_A62A               ; A61B
    LDA #$00                    ; A61D
    STA ObjSpeedXFrac,X         ; A61F
    STA ObjSpeedXHi,X           ; A622
    LDA #$01                    ; A625
    STA ObjSpeedXLo,X           ; A627
B0FC_A62A:
    RTS                         ; A62A
B0FC_A62B:
; data region $1F862B-$1F862B (table): bank 0FC $A62B: the low byte of entry 0 of the board cell PPU address table (49 words), read by LDA $A62B,Y at $A696 in QueueBoardCellBlock with Y = 2 x cell (ASL A / TAY at $A694), cell 0-48. Recordings read its high byte $A62C, which only LDA $A62C,Y at $A69B with Y = 0 reaches (Y is even), so the load before it read $A62B. Its own read flag is also the dummy read after the RTS at $A62A
    .byte $01
B0FC_A62C:
    .byte $D2,$01,$D8,$01,$DE,$01,$E4,$01,$EA,$01,$F0,$01,$F6,$02,$92,$02
    .byte $98,$02,$9E,$02,$A4,$02,$AA,$02,$B0,$02,$B6,$03,$52,$03,$58,$03
    .byte $5E,$03,$64,$03,$6A,$03,$70,$03,$76,$04,$12,$04,$18,$04,$1E,$04
    .byte $24,$04,$2A,$04,$30,$04,$36,$04,$D2,$04,$D8,$04,$DE,$04,$E4,$04
    .byte $EA
; data region $1F866D-$1F868C (table): bank 0FC: entries 33-48 of the PPU address table $A62B (49 words, one per board cell 0-48, up to StopObjectMotion $A68D), read by QueueBoardCellBlock $A696 with the cell number * 2
    .byte $04,$F0,$04,$F6,$05,$92,$05,$98,$05,$9E,$05,$A4,$05,$AA,$05,$B0
    .byte $05,$B6,$06,$52,$06,$58,$06,$5E,$06,$64,$06,$6A,$06,$70,$06,$76
StopObjectMotion:
; StopObjectY then StopObjectX for object X
    JSR StopObjectY             ; A68D
    JSR StopObjectX             ; A690
    RTS                         ; A693
QueueBoardCellBlock:
; A = board cell 0-48: PPU address from the table at $A62B, 2 x 2 tiles from screen offset $058C/$058D (QueueScreenBlockX2)
    ASL A                       ; A694
    TAY                         ; A695
    LDA B0FC_A62B,Y             ; A696
    STA $03                     ; A699
    LDA B0FC_A62C,Y             ; A69B
    STA $02                     ; A69E
    LDA BlockSrcOffset          ; A6A0
    STA $04                     ; A6A3
    LDA BlockSrcOffset+1        ; A6A5
    STA $05                     ; A6A8
    LDA #$02                    ; A6AA
    STA $06                     ; A6AC
    STA $07                     ; A6AE
    JSR QueueScreenBlockX2      ; A6B0
    RTS                         ; A6B3
B0FC_A6B4:
    JSR RecordRowMatch          ; A6B4
    JMP B0FC_A6D9               ; A6B7
FindRowMatches:
; scans the 7 x 7 board $05BF row by row for runs of three or more equal pieces; RecordRowMatch for each
    LDA Board,Y                 ; A6BA
    STA RowRunPiece             ; A6BD
B0FC_A6C0:
    INY                         ; A6C0
    TYA                         ; A6C1
    SEC                         ; A6C2
    SBC ScanCell                ; A6C3
    CMP #$07                    ; A6C6
    BCS B0FC_A6ED               ; A6C8
    LDA Board,Y                 ; A6CA
    CMP RowRunPiece             ; A6CD
    BEQ B0FC_A6E7               ; A6D0
    LDA RunLength               ; A6D2
    CMP #$02                    ; A6D5
    BCS B0FC_A6B4               ; A6D7
B0FC_A6D9:
    LDA Board,Y                 ; A6D9
    STA RowRunPiece             ; A6DC
    LDA #$00                    ; A6DF
    STA RunLength               ; A6E1
    JMP B0FC_A6C0               ; A6E4
B0FC_A6E7:
    INC RunLength               ; A6E7
    JMP B0FC_A6C0               ; A6EA
B0FC_A6ED:
    TYA                         ; A6ED
    STA ScanCell                ; A6EE
    LDA RunLength               ; A6F1
    CMP #$02                    ; A6F4
    BCC B0FC_A6FB               ; A6F6
    JSR RecordRowMatch          ; A6F8
B0FC_A6FB:
    LDA #$00                    ; A6FB
    STA RunLength               ; A6FD
    LDA ScanCell                ; A700
    CMP #$31                    ; A703
    BCC FindRowMatches          ; A705
    LDA #$00                    ; A707
    STA RowMatchCell            ; A709
    LDA RowMatchCount           ; A70C
    ASL A                       ; A70F
    TAX                         ; A710
    LDA #$FF                    ; A711
    STA RowMatches,X            ; A713
    RTS                         ; A716
B0FC_A717:
    TYA                         ; A717
    CLC                         ; A718
    ADC #$07                    ; A719
    STA ColMatchCell            ; A71B
    JMP B0FC_A725               ; A71E
B0FC_A721:
    TYA                         ; A721
    STA ColMatchCell            ; A722
B0FC_A725:
    LDA ColMatchCount           ; A725
    ASL A                       ; A728
    TAX                         ; A729
    LDA ColMatchCell            ; A72A
    STA ColMatches,X            ; A72D
    LDA ColRunLength            ; A730
    STA ColMatches+1,X          ; A733
    LDA PiecesMatched           ; A736
    CLC                         ; A739
    ADC ColRunLength            ; A73A
    STA PiecesMatched           ; A73D
    INC PiecesMatched           ; A740
    INC ColMatchCount           ; A743
    LDA #$00                    ; A746
    STA ColRunLength            ; A748
    JMP B0FC_A76E               ; A74B
FindColumnMatches:
; the same down the columns (cell + 7): each run's cell and length into the pairs at $0640/$0641, count $0598, $05A3 += length + 1; list ends with $FF
    LDA ScanCell                ; A74E
    TAY                         ; A751
    LDA Board,Y                 ; A752
    STA ColRunPiece             ; A755
B0FC_A758:
    INY                         ; A758
    INY                         ; A759
    INY                         ; A75A
    INY                         ; A75B
    INY                         ; A75C
    INY                         ; A75D
    INY                         ; A75E
    LDA Board,Y                 ; A75F
    CMP ColRunPiece             ; A762
    BEQ B0FC_A780               ; A765
    LDA ColRunLength            ; A767
    CMP #$02                    ; A76A
    BCS B0FC_A721               ; A76C
B0FC_A76E:
    LDA Board,Y                 ; A76E
    STA ColRunPiece             ; A771
    LDA #$00                    ; A774
    STA ColRunLength            ; A776
    CPY #$2A                    ; A779
    BCS B0FC_A78A               ; A77B
    JMP B0FC_A758               ; A77D
B0FC_A780:
    INC ColRunLength            ; A780
    CPY #$2A                    ; A783
    BCS B0FC_A78A               ; A785
    JMP B0FC_A758               ; A787
B0FC_A78A:
    LDA ColRunLength            ; A78A
    CMP #$02                    ; A78D
    BCS B0FC_A717               ; A78F
    INC ScanCell                ; A791
    LDA #$00                    ; A794
    STA ColRunLength            ; A796
    CPY #$30                    ; A799
    BCC FindColumnMatches       ; A79B
    LDA #$00                    ; A79D
    STA ColMatchCell            ; A79F
    LDA ColMatchCount           ; A7A2
    ASL A                       ; A7A5
    TAX                         ; A7A6
    LDA #$FF                    ; A7A7
    STA ColMatches,X            ; A7A9
    RTS                         ; A7AC
UndoSwap:
; exchanges $0573/$057F, $0574/$0580 and $057C/$0589 and puts the two pieces back ($0571 to cell $0572, $057A to cell $0581); $058B = 1
    LDA FirstTargetY            ; A7AD
    STA MoveDirBits             ; A7B0
    LDA SecondTargetY           ; A7B3
    STA FirstTargetY            ; A7B6
    LDA MoveDirBits             ; A7B9
    STA SecondTargetY           ; A7BC
    LDA FirstTargetX            ; A7BF
    STA MoveDirBits             ; A7C2
    LDA SecondTargetX           ; A7C5
    STA FirstTargetX            ; A7C8
    LDA MoveDirBits             ; A7CB
    STA SecondTargetX           ; A7CE
    LDA FirstMoveDir            ; A7D1
    STA MoveDirBits             ; A7D4
    LDA SecondMoveDir           ; A7D7
    STA FirstMoveDir            ; A7DA
    LDA MoveDirBits             ; A7DD
    STA SecondMoveDir           ; A7E0
    LDA FirstCell               ; A7E3
    TAY                         ; A7E6
    LDA FirstPiece              ; A7E7
    STA Board,Y                 ; A7EA
    LDA SecondCell              ; A7ED
    TAY                         ; A7F0
    LDA SecondPiece             ; A7F1
    STA Board,Y                 ; A7F4
    LDA #$01                    ; A7F7
    STA SwapUndone              ; A7F9
    RTS                         ; A7FC
ListCellsAboveMatches:
; from the row matches ($0636) the cells from each matched cell up to the top row into $05F0, from the column matches ($0640) into $067C; both lists end with $FF
    LDA RowMatchCount           ; A7FD
    STA SavedValue              ; A800
    LDY #$00                    ; A803
    LDA #$00                    ; A805
    STA ListIndex               ; A807
    LDA RowMatches              ; A80A
    CMP #$FF                    ; A80D
    BEQ B0FC_A880               ; A80F
B0FC_A811:
    LDA ListIndex               ; A811
    ASL A                       ; A814
    TAX                         ; A815
    LDA CellsAbove              ; A816
    STA RowAboveCounts,X        ; A819
    LDA RowMatchCount           ; A81C
    BEQ B0FC_A880               ; A81F
    DEC RowMatchCount           ; A821
    LDA ListIndex               ; A824
    ASL A                       ; A827
    TAX                         ; A828
    LDA RowMatches,X            ; A829
    STA RowMatchCell            ; A82C
    LDA RowMatches+1,X          ; A82F
    STA RunLength               ; A832
    LDA #$01                    ; A835
    STA CellsAbove              ; A837
    INC ListIndex               ; A83A
B0FC_A83D:
    DEC RowMatchCell            ; A83D
    LDA RowMatchCell            ; A840
    STA MatchFrame              ; A843
    STA RowAboveCells,Y         ; A846
    INY                         ; A849
B0FC_A84A:
    LDA RowMatchCell            ; A84A
    CMP #$07                    ; A84D
    BCC B0FC_A867               ; A84F
    LDA RowMatchCell            ; A851
    SEC                         ; A854
    SBC #$07                    ; A855
    STA RowMatchCell            ; A857
    LDA RowMatchCell            ; A85A
    STA RowAboveCells,Y         ; A85D
    INY                         ; A860
    INC CellsAbove              ; A861
    JMP B0FC_A84A               ; A864
B0FC_A867:
    LDA RunLength               ; A867
    BEQ B0FC_A87D               ; A86A
    DEC RunLength               ; A86C
    LDA #$01                    ; A86F
    STA CellsAbove              ; A871
    LDA MatchFrame              ; A874
    STA RowMatchCell            ; A877
    JMP B0FC_A83D               ; A87A
B0FC_A87D:
    JMP B0FC_A811               ; A87D
B0FC_A880:
    LDA SavedValue              ; A880
    STA RowMatchCount           ; A883
    LDA #$FF                    ; A886
    STA RowAboveCells,Y         ; A888
    LDA ColMatchCount           ; A88B
    STA SavedValue              ; A88E
    LDY #$00                    ; A891
    LDA #$00                    ; A893
    STA ListIndex               ; A895
    LDA ColMatches              ; A898
    CMP #$FF                    ; A89B
    BEQ B0FC_A8DE               ; A89D
B0FC_A89F:
    LDA ListIndex               ; A89F
    ASL A                       ; A8A2
    TAX                         ; A8A3
    TYA                         ; A8A4
    STA ColListStart,X          ; A8A5
    LDA ColMatchCount           ; A8A8
    BEQ B0FC_A8DE               ; A8AB
    DEC ColMatchCount           ; A8AD
    LDA ListIndex               ; A8B0
    ASL A                       ; A8B3
    TAX                         ; A8B4
    LDA ColMatches,X            ; A8B5
    STA ColMatchCell            ; A8B8
    LDA ColMatches+1,X          ; A8BB
    STA ColRunLength            ; A8BE
    INC ListIndex               ; A8C1
B0FC_A8C4:
    LDA ColMatchCell            ; A8C4
    SEC                         ; A8C7
    SBC #$07                    ; A8C8
    STA ColMatchCell            ; A8CA
    LDA ColMatchCell            ; A8CD
    STA ColAboveCells,Y         ; A8D0
    INY                         ; A8D3
    LDA ColMatchCell            ; A8D4
    CMP #$07                    ; A8D7
    BCS B0FC_A8C4               ; A8D9
    JMP B0FC_A89F               ; A8DB
B0FC_A8DE:
    LDA #$FF                    ; A8DE
    STA ColAboveCells,Y         ; A8E0
    LDA SavedValue              ; A8E3
    STA ColMatchCount           ; A8E6
    RTS                         ; A8E9
DrawMatchFrame:
; queues every matched cell of the two lists with the tile block of frame $058E (table $A9D6), WaitFrameRunObjects after each
    LDA RowMatchCount           ; A8EA
    STA SavedValue              ; A8ED
    LDA RowMatches              ; A8F0
    CMP #$FF                    ; A8F3
    BEQ B0FC_A958               ; A8F5
    LDA #$00                    ; A8F7
    STA ListIndex               ; A8F9
    LDY #$00                    ; A8FC
B0FC_A8FE:
    LDA RowMatchCount           ; A8FE
    BEQ B0FC_A958               ; A901
    DEC RowMatchCount           ; A903
    LDA ListIndex               ; A906
    ASL A                       ; A909
    TAX                         ; A90A
    LDA RowAboveCounts+2,X      ; A90B
    STA CellsAbove              ; A90E
    LDA RowMatches+1,X          ; A911
    STA RunLength               ; A914
    INC ListIndex               ; A917
B0FC_A91A:
    LDA RowAboveCells,Y         ; A91A
    CMP #$FF                    ; A91D
    BEQ B0FC_A958               ; A91F
    TYA                         ; A921
    STA TitleChoice             ; A922
    LDA MatchFrame              ; A925
    ASL A                       ; A928
    TAY                         ; A929
    LDA B0FC_A9D6,Y             ; A92A
    STA BlockSrcOffset          ; A92D
    LDA B0FC_A9D7,Y             ; A930
    STA BlockSrcOffset+1        ; A933
    LDA TitleChoice             ; A936
    TAY                         ; A939
    LDA RowAboveCells,Y         ; A93A
    JSR QueueBoardCellBlock     ; A93D
    JSR WaitFrameRunObjects     ; A940
    LDA TitleChoice             ; A943
    TAY                         ; A946
    TYA                         ; A947
    CLC                         ; A948
    ADC CellsAbove              ; A949
    TAY                         ; A94C
    LDA RunLength               ; A94D
    BEQ B0FC_A8FE               ; A950
    DEC RunLength               ; A952
    JMP B0FC_A91A               ; A955
B0FC_A958:
    LDA SavedValue              ; A958
    STA RowMatchCount           ; A95B
    LDA ColMatchCount           ; A95E
    STA SavedValue              ; A961
    LDY #$00                    ; A964
    LDA ColMatches              ; A966
    CMP #$FF                    ; A969
    BEQ B0FC_A9C5               ; A96B
    LDA #$00                    ; A96D
    STA ListIndex               ; A96F
B0FC_A972:
    LDA ColMatchCount           ; A972
    BEQ B0FC_A9C5               ; A975
    DEC ColMatchCount           ; A977
    LDA ListIndex               ; A97A
    ASL A                       ; A97D
    TAX                         ; A97E
    LDA ColMatches+1,X          ; A97F
    STA ColRunLength            ; A982
    LDA ColListStart,X          ; A985
    TAY                         ; A988
    INC ListIndex               ; A989
B0FC_A98C:
    LDA ColAboveCells,Y         ; A98C
    CMP #$FF                    ; A98F
    BEQ B0FC_A9C5               ; A991
    TYA                         ; A993
    STA TitleChoice             ; A994
    LDA MatchFrame              ; A997
    ASL A                       ; A99A
    TAY                         ; A99B
    LDA B0FC_A9D6,Y             ; A99C
    STA BlockSrcOffset          ; A99F
    LDA B0FC_A9D7,Y             ; A9A2
    STA BlockSrcOffset+1        ; A9A5
    LDA TitleChoice             ; A9A8
    TAY                         ; A9AB
    LDA ColAboveCells,Y         ; A9AC
    JSR QueueBoardCellBlock     ; A9AF
    JSR WaitFrameRunObjects     ; A9B2
    LDA TitleChoice             ; A9B5
    TAY                         ; A9B8
    LDA ColRunLength            ; A9B9
    BEQ B0FC_A972               ; A9BC
    DEC ColRunLength            ; A9BE
    INY                         ; A9C1
    JMP B0FC_A98C               ; A9C2
B0FC_A9C5:
    LDA SavedValue              ; A9C5
    STA ColMatchCount           ; A9C8
    LDA #$00                    ; A9CB
    STA MatchPending            ; A9CD
    LDA #$01                    ; A9D0
    STA FlashRunning            ; A9D2
    RTS                         ; A9D5
B0FC_A9D6:
; data region $1F89D6-$1F89D6 (table): bank 0FC $A9D6: the low byte of entry 0 of the match animation offset table (words), read by LDA $A9D6,Y at $A92A and $A99C with Y = 2 x MatchFrame (ASL A / TAY). Recordings read its high byte $A9D7, which only LDA $A9D7,Y at $A930/$A9A2 with Y = 0 reaches (Y is even), so the load before it read $A9D6. Its own read flag is also the dummy read after the RTS at $A9D5
    .byte $40
B0FC_A9D7:
    .byte $0C,$40,$0C,$40,$0C,$44,$0C,$44,$0C,$44,$0C,$48,$0C,$48,$0C,$48
    .byte $0C,$4C,$0C,$4C,$0C
; data region $1F89EC-$1F89ED (unused): bank 0FC: entry 11 ($0C4C, the same value as entries 9-10) of the screen offset table $A9D6 (12 words up to DrawSwapTargetCell $A9EE); DrawMatchFrame reads it with MatchFrame * 2 ($A92A, $A99C), and MatchFrame only runs 0-10 ($A32E sets 0, $A343-$A34E stop at $0A); no other reference to $A9EC
    .byte $4C,$0C
DrawSwapTargetCell:
; board cell $0581: GetPieceTileOffset of its piece, then QueueBoardCellBlock
    LDA SecondCell              ; A9EE
    TAY                         ; A9F1
    LDA Board,Y                 ; A9F2
    ASL A                       ; A9F5
    TAY                         ; A9F6
    JSR GetPieceTileOffset      ; A9F7
    LDA SecondCell              ; A9FA
    JSR QueueBoardCellBlock     ; A9FD
    RTS                         ; AA00
RefillMatchedCells:
; MatchCountToPoints, AddPointsToTotal, AddPointsToDigits; then moves the pieces above each match down ($05BF) and fills the top with random pieces 0-5 (RandomNext)
    JSR MatchCountToPoints      ; AA01
    JSR AddPointsToTotal        ; AA04
    JSR AddPointsToDigits       ; AA07
    TXA                         ; AA0A
    STA MatchFrame              ; AA0B
    LDA ColMatches              ; AA0E
    CMP #$FF                    ; AA11
    BEQ B0FC_AA76               ; AA13
    LDA #$00                    ; AA15
    STA MatchEntry              ; AA17
    LDY #$00                    ; AA1A
B0FC_AA1C:
    LDA ColMatchCount           ; AA1C
    BEQ B0FC_AA71               ; AA1F
    JSR TakeColumnMatch         ; AA21
B0FC_AA24:
    LDA ColAboveCells,Y         ; AA24
    STA TitleChoice             ; AA27
    CPX ColEntryEnd             ; AA2A
    BEQ B0FC_AA44               ; AA2D
    LDA ColAboveCells,X         ; AA2F
    STA ListIndex               ; AA32
    INY                         ; AA35
    INX                         ; AA36
    LDA ColAboveCells,Y         ; AA37
    CMP #$FF                    ; AA3A
    BEQ B0FC_AA76               ; AA3C
    JSR CopyBoardCell           ; AA3E
    JMP B0FC_AA24               ; AA41
B0FC_AA44:
    JSR RandomNext              ; AA44
    LDA RandomSeed              ; AA47
    AND #$0F                    ; AA49
    CMP #$06                    ; AA4B
    BCS B0FC_AA44               ; AA4D
    TYA                         ; AA4F
    STA SavedValue              ; AA50
    LDA TitleChoice             ; AA53
    TAY                         ; AA56
    LDA RandomSeed              ; AA57
    AND #$0F                    ; AA59
    STA Board,Y                 ; AA5B
    LDA SavedValue              ; AA5E
    TAY                         ; AA61
    INY                         ; AA62
    CPY ColEntryEnd             ; AA63
    BEQ B0FC_AA1C               ; AA66
    LDA ColAboveCells,Y         ; AA68
    STA TitleChoice             ; AA6B
    JMP B0FC_AA44               ; AA6E
B0FC_AA71:
    LDA MatchFrame              ; AA71
    TAX                         ; AA74
    RTS                         ; AA75
B0FC_AA76:
    LDA #$00                    ; AA76
    STA MatchEntry              ; AA78
    LDY #$00                    ; AA7B
    LDA RowMatches              ; AA7D
    CMP #$FF                    ; AA80
    BEQ B0FC_AA71               ; AA82
B0FC_AA84:
    LDA MatchEntry              ; AA84
    ASL A                       ; AA87
    TAX                         ; AA88
    LDA RowAboveCounts+2,X      ; AA89
    STA CellsAbove              ; AA8C
    LDA RowMatchCount           ; AA8F
    BEQ B0FC_AA71               ; AA92
    DEC RowMatchCount           ; AA94
    JSR TakeRowMatch            ; AA97
B0FC_AA9A:
    LDA RowAboveCells,Y         ; AA9A
    CMP #$FF                    ; AA9D
    BEQ B0FC_AA71               ; AA9F
    STA TitleChoice             ; AAA1
    LDA RowAboveCells+1,Y       ; AAA4
    STA ListIndex               ; AAA7
    LDA CellsAbove              ; AAAA
    BEQ B0FC_AAD1               ; AAAD
    TYA                         ; AAAF
    STA IndexSave               ; AAB0
    LDA TitleChoice             ; AAB3
    TAY                         ; AAB6
    LDA ListIndex               ; AAB7
    TAX                         ; AABA
    LDA Board,X                 ; AABB
    STA Board,Y                 ; AABE
    LDA IndexSave               ; AAC1
    TAY                         ; AAC4
    INY                         ; AAC5
    DEC CellsAbove              ; AAC6
    LDA CellsAbove              ; AAC9
    BEQ B0FC_AAD5               ; AACC
    JMP B0FC_AA9A               ; AACE
B0FC_AAD1:
    LDA TitleChoice             ; AAD1
    TAX                         ; AAD4
B0FC_AAD5:
    JSR RandomNext              ; AAD5
    LDA RandomSeed              ; AAD8
    AND #$0F                    ; AADA
    CMP #$06                    ; AADC
    BCS B0FC_AAD5               ; AADE
    LDA RandomSeed              ; AAE0
    AND #$0F                    ; AAE2
    STA Board,X                 ; AAE4
    INY                         ; AAE7
    LDA SavedValue              ; AAE8
    STA CellsAbove              ; AAEB
    LDA RunLength               ; AAEE
    BEQ B0FC_AAF9               ; AAF1
    DEC RunLength               ; AAF3
    JMP B0FC_AA9A               ; AAF6
B0FC_AAF9:
    JMP B0FC_AA84               ; AAF9
RedrawMatchedCells:
; ResetSwapState, redraws every cell of the two lists (DrawBoardCell) one per frame, DrawStatusDigits, FindMatches; no new match: ShortenTimeBar and clears $05AD/$05AE, else $0592 = 1
    JSR ResetSwapState          ; AAFC
    LDA ColMatches              ; AAFF
    CMP #$FF                    ; AB02
    BEQ B0FC_AB1B               ; AB04
    LDY #$00                    ; AB06
B0FC_AB08:
    LDA ColAboveCells,Y         ; AB08
    CMP #$FF                    ; AB0B
    BEQ B0FC_AB1B               ; AB0D
    STA MatchFrame              ; AB0F
    JSR DrawBoardCell           ; AB12
    JSR WaitFrameRunObjects     ; AB15
    JMP B0FC_AB08               ; AB18
B0FC_AB1B:
    LDA RowMatches              ; AB1B
    CMP #$FF                    ; AB1E
    BEQ B0FC_AB37               ; AB20
    LDY #$00                    ; AB22
B0FC_AB24:
    LDA RowAboveCells,Y         ; AB24
    CMP #$FF                    ; AB27
    BEQ B0FC_AB37               ; AB29
    STA MatchFrame              ; AB2B
    JSR DrawBoardCell           ; AB2E
    JSR WaitFrameRunObjects     ; AB31
    JMP B0FC_AB24               ; AB34
B0FC_AB37:
    JSR DrawStatusDigits        ; AB37
    LDA #$00                    ; AB3A
    STA FlashRunning            ; AB3C
    JSR FindMatches             ; AB3F
    LDA ColMatches              ; AB42
    CMP #$FF                    ; AB45
    BNE B0FC_AB5F               ; AB47
    LDA RowMatches              ; AB49
    CMP #$FF                    ; AB4C
    BNE B0FC_AB5F               ; AB4E
    JSR ShortenTimeBar          ; AB50
    JSR ResetSwapState          ; AB53
    LDA #$00                    ; AB56
    STA SwapBusy                ; AB58
    STA PlayPhase               ; AB5B
    RTS                         ; AB5E
B0FC_AB5F:
    LDA #$01                    ; AB5F
    STA MatchPending            ; AB61
    RTS                         ; AB64
DrawBoardCell:
; cell $058E: GetPieceTileOffset of its piece, QueueBoardCellBlock; returns Y + 1
    TYA                         ; AB65
    STA ListIndex               ; AB66
    LDA MatchFrame              ; AB69
    TAY                         ; AB6C
    LDA Board,Y                 ; AB6D
    ASL A                       ; AB70
    TAY                         ; AB71
    JSR GetPieceTileOffset      ; AB72
    LDA MatchFrame              ; AB75
    JSR QueueBoardCellBlock     ; AB78
    LDA ListIndex               ; AB7B
    TAY                         ; AB7E
    INY                         ; AB7F
    RTS                         ; AB80
FindMatches:
; clears the match lists ($0636 and $0640 = $FF, counts $0597/$0598, $05A3), then FindRowMatches and FindColumnMatches; keeps X
    TXA                         ; AB81
    STA MatchFrame              ; AB82
    LDA #$00                    ; AB85
    STA ScanCell                ; AB87
    STA RunLength               ; AB8A
    STA RowMatchCell            ; AB8D
    STA ColMatchCell            ; AB90
    STA RowMatchCount           ; AB93
    STA PiecesMatched           ; AB96
    LDA #$FF                    ; AB99
    STA RowMatches              ; AB9B
    LDY #$00                    ; AB9E
    JSR FindRowMatches          ; ABA0
    LDA #$00                    ; ABA3
    STA ScanCell                ; ABA5
    STA ColRunLength            ; ABA8
    STA ColMatchCount           ; ABAB
    LDA #$FF                    ; ABAE
    STA ColMatches              ; ABB0
    JSR FindColumnMatches       ; ABB3
    LDA MatchFrame              ; ABB6
    TAX                         ; ABB9
    RTS                         ; ABBA
ResetSwapState:
; clears $057F-$058B and $0596; $057D = $057E = 6
    LDA #$00                    ; ABBB
    STA SecondTargetY           ; ABBD
    STA SecondTargetX           ; ABC0
    STA SecondCell              ; ABC3
    STA RowRunPiece             ; ABC6
    STA RunLength               ; ABC9
    STA ColRunLength            ; ABCC
    STA ScanCell                ; ABCF
    STA RowMatchCell            ; ABD2
    STA ColMatchCell            ; ABD5
    STA ColRunPiece             ; ABD8
    STA SecondMoveDir           ; ABDB
    STA MoveDirBits             ; ABDE
    STA SwapUndone              ; ABE1
    STA CellsAbove              ; ABE4
    LDA #$06                    ; ABE7
    STA SwapPiece1              ; ABE9
    STA SwapPiece2              ; ABEC
    RTS                         ; ABEF
TakeRowMatch:
; entry $0595 of the row match list $0636/$0637 into cell $0586 and length $0583; $0595 + 1, $0596 - 1
    LDA MatchEntry              ; ABF0
    ASL A                       ; ABF3
    TAX                         ; ABF4
    LDA RowMatches,X            ; ABF5
    STA RowMatchCell            ; ABF8
    LDA RowMatches+1,X          ; ABFB
    STA RunLength               ; ABFE
    INC MatchEntry              ; AC01
    DEC CellsAbove              ; AC04
    LDA CellsAbove              ; AC07
    STA SavedValue              ; AC0A
    RTS                         ; AC0D
RecordRowMatch:
; Y = cell: appends cell and run length $0583 to the list at $0636, $05A3 += length + 1, $0597 + 1
    TYA                         ; AC0E
    STA RowMatchCell            ; AC0F
    LDA RowMatchCount           ; AC12
    ASL A                       ; AC15
    TAX                         ; AC16
    LDA RowMatchCell            ; AC17
    STA RowMatches,X            ; AC1A
    LDA RunLength               ; AC1D
    STA RowMatches+1,X          ; AC20
    LDA PiecesMatched           ; AC23
    CLC                         ; AC26
    ADC RunLength               ; AC27
    STA PiecesMatched           ; AC2A
    INC PiecesMatched           ; AC2D
    INC RowMatchCount           ; AC30
    RTS                         ; AC33
TakeColumnMatch:
; $0598 - 1; entry $0595 of the column list $0640/$0641 into $0587/$0584 (+1), $0654 entry into $0599; X = Y + length
    DEC ColMatchCount           ; AC34
    LDA MatchEntry              ; AC37
    ASL A                       ; AC3A
    TAX                         ; AC3B
    LDA ColMatches,X            ; AC3C
    STA ColMatchCell            ; AC3F
    LDA ColMatches+1,X          ; AC42
    STA ColRunLength            ; AC45
    LDA RecordTable,X           ; AC48
    STA ColEntryEnd             ; AC4B
    INC MatchEntry              ; AC4E
    INC ColRunLength            ; AC51
    TYA                         ; AC54
    CLC                         ; AC55
    ADC ColRunLength            ; AC56
    TAX                         ; AC59
    RTS                         ; AC5A
CopyBoardCell:
; board $05BF[$0590] = $05BF[$058F]; keeps X and Y
    TYA                         ; AC5B
    STA SavedValue              ; AC5C
    TXA                         ; AC5F
    STA IndexSave               ; AC60
    LDA TitleChoice             ; AC63
    TAY                         ; AC66
    LDA ListIndex               ; AC67
    TAX                         ; AC6A
    LDA Board,X                 ; AC6B
    STA Board,Y                 ; AC6E
    LDA SavedValue              ; AC71
    TAY                         ; AC74
    LDA IndexSave               ; AC75
    TAX                         ; AC78
    RTS                         ; AC79
B0FC_AC7A:
; data region $1F8C7A-$1F8C7A (table): bank 0FC $AC7A: the first byte of entry 0 of the 2-byte position table read by LDA $AC7A,Y at $ACBF (to EVTDispX) and LDA $AC7B,Y at $ACC5 with Y = 2 x MatchFrame (ASL A / TAY at $ACBD). Recordings read $AC7B, which only the second load with Y = 0 reaches (Y is even), so the load before it read $AC7A. Its own read flag is also the dummy read after the RTS at $AC79
    .byte $10
B0FC_AC7B:
    .byte $18,$58,$C8,$F0,$B8,$00,$98,$70,$18,$A8,$A8,$90,$B8,$80,$18,$08
    .byte $48,$18,$28,$10,$D8,$50,$98,$F0,$18,$A8,$A8
B0FC_AC96:
    .byte $44
B0FC_AC97:
    .byte $6C,$44,$92,$44,$BA
StepWanderPosition:
; every 16 calls moves $058E to the next of 14 positions (wrapping) and puts the table entry at $AC7A in EVTDispX/EVTDispY of object X
    INC MatchEntry              ; AC9C
    LDA MatchEntry              ; AC9F
    CMP #$10                    ; ACA2
    BCC B0FC_ACBA               ; ACA4
    LDA #$00                    ; ACA6
    STA MatchEntry              ; ACA8
    LDA MatchFrame              ; ACAB
    CMP #$0D                    ; ACAE
    BCC B0FC_ACB7               ; ACB0
    LDA #$FF                    ; ACB2
    STA MatchFrame              ; ACB4
B0FC_ACB7:
    INC MatchFrame              ; ACB7
B0FC_ACBA:
    LDA MatchFrame              ; ACBA
    ASL A                       ; ACBD
    TAY                         ; ACBE
    LDA B0FC_AC7A,Y             ; ACBF
    STA EVTDispX,X              ; ACC2
    LDA B0FC_AC7B,Y             ; ACC5
    STA EVTDispY,X              ; ACC8
    RTS                         ; ACCB
MatchCountToPoints:
; $05A3 (pieces matched): 3 -> 5, 4 -> 6, anything else -> $10
    LDA PiecesMatched           ; ACCC
    CMP #$03                    ; ACCF
    BNE B0FC_ACD9               ; ACD1
    LDA #$05                    ; ACD3
    STA PiecesMatched           ; ACD5
    RTS                         ; ACD8
B0FC_ACD9:
    LDA PiecesMatched           ; ACD9
    CMP #$04                    ; ACDC
    BNE B0FC_ACE6               ; ACDE
    LDA #$06                    ; ACE0
    STA PiecesMatched           ; ACE2
    RTS                         ; ACE5
B0FC_ACE6:
    LDA #$10                    ; ACE6
    STA PiecesMatched           ; ACE8
    RTS                         ; ACEB
AddPointsToTotal:
; 16-bit $05AF (high) / $05B0 (low) += $05A3
    LDA TotalPoints+1           ; ACEC
    CLC                         ; ACEF
    ADC PiecesMatched           ; ACF0
    STA TotalPoints+1           ; ACF3
    LDA TotalPoints             ; ACF6
    ADC #$00                    ; ACF9
    STA TotalPoints             ; ACFB
    RTS                         ; ACFE
AddPointsToDigits:
; adds $05A3 to the decimal digits $059F-$05A2 one unit at a time; stops at 9999
    LDA PiecesMatched           ; ACFF
    BEQ B0FC_AD46               ; AD02
    LDA ScoreDigits             ; AD04
    CMP #$09                    ; AD07
    BNE B0FC_AD47               ; AD09
    LDA #$00                    ; AD0B
    STA ScoreDigits             ; AD0D
    LDA ScoreDigits+1           ; AD10
    CMP #$09                    ; AD13
    BNE B0FC_AD50               ; AD15
    LDA #$00                    ; AD17
    STA ScoreDigits+1           ; AD19
    LDA ScoreDigits+2           ; AD1C
    CMP #$09                    ; AD1F
    BNE B0FC_AD59               ; AD21
    LDA #$00                    ; AD23
    STA ScoreDigits+2           ; AD25
    LDA ScoreDigits+3           ; AD28
    CMP #$09                    ; AD2B
    BEQ B0FC_AD38               ; AD2D
    INC ScoreDigits+3           ; AD2F
    DEC PiecesMatched           ; AD32
    JMP AddPointsToDigits       ; AD35
B0FC_AD38:
    LDA #$09                    ; AD38
    STA ScoreDigits+3           ; AD3A
    STA ScoreDigits+2           ; AD3D
    STA ScoreDigits+1           ; AD40
    STA ScoreDigits             ; AD43
B0FC_AD46:
    RTS                         ; AD46
B0FC_AD47:
    INC ScoreDigits             ; AD47
    DEC PiecesMatched           ; AD4A
    JMP AddPointsToDigits       ; AD4D
B0FC_AD50:
    INC ScoreDigits+1           ; AD50
    DEC PiecesMatched           ; AD53
    JMP AddPointsToDigits       ; AD56
B0FC_AD59:
    INC ScoreDigits+2           ; AD59
    DEC PiecesMatched           ; AD5C
    JMP AddPointsToDigits       ; AD5F
DrawStatusDigits:
; digits $05A2/$05A1/$05A0/$059F at PPU $0404-$040A, then $05A5 as two digits at PPU $058A/$058C
    LDA #$04                    ; AD62
    STA $02                     ; AD64
    LDA #$04                    ; AD66
    STA $03                     ; AD68
    LDA ScoreDigits+3           ; AD6A
    JSR QueueDigitTile          ; AD6D
    LDA #$06                    ; AD70
    STA $02                     ; AD72
    LDA #$04                    ; AD74
    STA $03                     ; AD76
    LDA ScoreDigits+2           ; AD78
    JSR QueueDigitTile          ; AD7B
    LDA #$08                    ; AD7E
    STA $02                     ; AD80
    LDA #$04                    ; AD82
    STA $03                     ; AD84
    LDA ScoreDigits+1           ; AD86
    JSR QueueDigitTile          ; AD89
    LDA #$0A                    ; AD8C
    STA $02                     ; AD8E
    LDA #$04                    ; AD90
    STA $03                     ; AD92
    LDA ScoreDigits             ; AD94
    JSR QueueDigitTile          ; AD97
    LDA MatchedMoves            ; AD9A
    STA DigitOnes               ; AD9D
    LDA #$00                    ; ADA0
    STA DigitTens               ; ADA2
    JSR SplitTensDigit          ; ADA5
    LDA #$8A                    ; ADA8
    STA $02                     ; ADAA
    LDA #$05                    ; ADAC
    STA $03                     ; ADAE
    LDA DigitTens               ; ADB0
    JSR QueueDigitTile          ; ADB3
    LDA #$8C                    ; ADB6
    STA $02                     ; ADB8
    LDA #$05                    ; ADBA
    STA $03                     ; ADBC
    LDA DigitOnes               ; ADBE
    JSR QueueDigitTile          ; ADC1
    RTS                         ; ADC4
QueueDigitTile:
; digit A: tile from table $ADDD (1 x 1 block) queued to PPU ($02)
    ASL A                       ; ADC5
    TAY                         ; ADC6
    LDA B0FC_ADDD,Y             ; ADC7
    STA $05                     ; ADCA
    LDA B0FC_ADDE,Y             ; ADCC
    STA $04                     ; ADCF
    LDA #$01                    ; ADD1
    STA $06                     ; ADD3
    LDA #$01                    ; ADD5
    STA $07                     ; ADD7
    JSR QueueScreenBlockX2      ; ADD9
    RTS                         ; ADDC
B0FC_ADDD:
; data region $1F8DDD-$1F8DDD (table): bank 0FC $ADDD: the low byte of entry 0 (digit 0) of the digit tile table (10 words), read by LDA $ADDD,Y at $ADC7 in QueueDigitTile with Y = 2 x digit (ASL A / TAY at $ADC5). Recordings read its high byte $ADDE, which only LDA $ADDE,Y at $ADCC with Y = 0 reaches (Y is even), so the load before it read $ADDD. Its own read flag is also the dummy read after the RTS at $ADDC
    .byte $0B
B0FC_ADDE:
    .byte $16,$0B,$18,$0B,$1A,$0B,$1C,$0B,$1E,$0B,$20
; data region $1F8DE9-$1F8DF0 (table): bank 0FC: entries for digits 6-9 of the digit tile table $ADDD (10 words up to GetPieceTileOffset $ADF1), read by QueueDigitTile $ADC7 with the digit * 2
    .byte $0B,$22,$0B,$24,$0B,$26,$0B,$28
GetPieceTileOffset:
; Y = piece * 2: screen offset $058C/$058D from the table of piece set $05A7 (0 $B343, 1 $B34F, else $B35B)
    LDA PieceSet                ; ADF1
    BNE B0FC_AE03               ; ADF4
    LDA B0FC_B343,Y             ; ADF6
    STA BlockSrcOffset          ; ADF9
    LDA B0FC_B344,Y             ; ADFC
    STA BlockSrcOffset+1        ; ADFF
    RTS                         ; AE02
B0FC_AE03:
    LDA PieceSet                ; AE03
    CMP #$01                    ; AE06
    BNE B0FC_AE17               ; AE08
    LDA B0FC_B34F,Y             ; AE0A
    STA BlockSrcOffset          ; AE0D
    LDA B0FC_B350,Y             ; AE10
    STA BlockSrcOffset+1        ; AE13
    RTS                         ; AE16
B0FC_AE17:
    LDA B0FC_B35B,Y             ; AE17
    STA BlockSrcOffset          ; AE1A
    LDA B0FC_B35C,Y             ; AE1D
    STA BlockSrcOffset+1        ; AE20
    RTS                         ; AE23
SplitTensDigit:
; $05A8 into tens $05A9 and ones $05A8; starts with an unused read of $5800
    LDA $5800                   ; AE24
    LDA DigitOnes               ; AE27
    CMP #$0A                    ; AE2A
    BCC B0FC_AE3D               ; AE2C
    LDA DigitOnes               ; AE2E
    SEC                         ; AE31
    SBC #$0A                    ; AE32
    STA DigitOnes               ; AE34
    INC DigitTens               ; AE37
    JMP SplitTensDigit          ; AE3A
B0FC_AE3D:
    RTS                         ; AE3D
ShortenTimeBar:
; $059C (bar length) - 3, not below 0, and EraseTimeBarSegment at its end ($05AB/$05AC - 4, or $0158)
    LDA TimeBarLength           ; AE3E
    CMP #$03                    ; AE41
    BCC B0FC_AE61               ; AE43
    LDA TimeBarLength           ; AE45
    SEC                         ; AE48
    SBC #$03                    ; AE49
    STA TimeBarLength           ; AE4B
    LDA TimeBarEndPpu           ; AE4E
    SEC                         ; AE51
    SBC #$04                    ; AE52
    STA $02                     ; AE54
    LDA TimeBarEndPpu+1         ; AE56
    SBC #$00                    ; AE59
    STA $03                     ; AE5B
    JSR EraseTimeBarSegment     ; AE5D
    RTS                         ; AE60
B0FC_AE61:
    LDA #$00                    ; AE61
    STA TimeBarLength           ; AE63
    LDA #$58                    ; AE66
    STA $02                     ; AE68
    LDA #$01                    ; AE6A
    STA $03                     ; AE6C
    JSR EraseTimeBarSegment     ; AE6E
    RTS                         ; AE71
B0FC_AE72:
    RTS                         ; AE72
CheckSwapArrived:
; unless $058B: $05BE = 1 and $0589 = 0 once object X reaches $0573 (Y, bits 3/2 of $0589) or $0574 (X, bits 1/0); starts with an unused read of $5100
    LDA $5100                   ; AE73
    LDA #$00                    ; AE76
    STA SwapArrived             ; AE78
    LDA SwapUndone              ; AE7B
    BNE B0FC_AE72               ; AE7E
    LDA SecondMoveDir           ; AE80
    AND #$08                    ; AE83
    BEQ B0FC_AE9D               ; AE85
    LDA EVTYPosiL,X             ; AE87
    CMP FirstTargetY            ; AE8A
    BCC B0FC_AE92               ; AE8D
    BEQ B0FC_AE92               ; AE8F
    RTS                         ; AE91
B0FC_AE92:
    LDA #$00                    ; AE92
    STA SecondMoveDir           ; AE94
    LDA #$01                    ; AE97
    STA SwapArrived             ; AE99
    RTS                         ; AE9C
B0FC_AE9D:
    LDA SecondMoveDir           ; AE9D
    AND #$04                    ; AEA0
    BEQ B0FC_AEAD               ; AEA2
    LDA EVTYPosiL,X             ; AEA4
    CMP FirstTargetY            ; AEA7
    BCS B0FC_AE92               ; AEAA
    RTS                         ; AEAC
B0FC_AEAD:
    LDA SecondMoveDir           ; AEAD
    AND #$02                    ; AEB0
    BEQ B0FC_AEBF               ; AEB2
    LDA EVTXPosiL,X             ; AEB4
    CMP FirstTargetX            ; AEB7
    BEQ B0FC_AE92               ; AEBA
    BCC B0FC_AE92               ; AEBC
    RTS                         ; AEBE
B0FC_AEBF:
    LDA SecondMoveDir           ; AEBF
    AND #$01                    ; AEC2
    BEQ B0FC_AE72               ; AEC4
    LDA EVTXPosiL,X             ; AEC6
    CMP FirstTargetX            ; AEC9
    BEQ B0FC_AE92               ; AECC
    BCS B0FC_AE92               ; AECE
    RTS                         ; AED0
EndSwapMove:
; $0589 = $067B = 0, StopObjectMotion, DrawSwapTargetCell, object action 0
    LDA #$00                    ; AED1
    STA SecondMoveDir           ; AED3
    STA SecondPieceMoving       ; AED6
    JSR StopObjectMotion        ; AED9
    JSR DrawSwapTargetCell      ; AEDC
    LDA #$00                    ; AEDF
    STA EVTAction,X             ; AEE1
    LDA EVTConvert,X            ; AEE4
    AND #$8F                    ; AEE7
    ORA #$80                    ; AEE9
    STA EVTConvert,X            ; AEEB
    RTS                         ; AEEE
DispatchGameState:
; called by StateMajor4 ($C367): JumpTableA on the low nibble of StateMajor to State40-State49
    LDA StateMajor              ; AEEF
    AND #$0F                    ; AEF1
    JSR JumpTableA              ; AEF3
    .word State40               ; AEF6
    .word State41               ; AEF8
    .word State42               ; AEFA
    .word State43               ; AEFC
    .word State44               ; AEFE
    .word State45               ; AF00
    .word State46               ; AF02
    .word State47               ; AF04
    .word State48               ; AF06
    .word State49               ; AF08
State40:
    LDA #$A8                    ; AF0A
    STA PPUCTRL_Shadow          ; AF0C
    LDA PPUMASK_Shadow          ; AF0E
    ORA #$1E                    ; AF10
    STA PPUMASK_Shadow          ; AF12
    LDA #$40                    ; AF14
    STA Reg2010_Shadow          ; AF16
    JSR InitRecordTable         ; AF18
    LDA #$41                    ; AF1B
    JSR SetStateMajor           ; AF1D
    RTS                         ; AF20
State41:
    JSR ClearAllObjects         ; AF21
    LDA #$00                    ; AF24
    STA StageNumber             ; AF26
    JSR LoadStage               ; AF28
    LDA #$00                    ; AF2B
    STA SndRequest              ; AF2D
    JSR SpawnType4Object        ; AF30
    LDA #$44                    ; AF33
    JSR SetStateMajor           ; AF35
    RTS                         ; AF38
State42:
    LDA #$00                    ; AF39
    STA StageStartNametable     ; AF3B
    STA StageStartScrollY       ; AF3D
    STA StageStartScrollX       ; AF3F
    JSR DrawNextBoardCell       ; AF41
    LDA BoardDrawState          ; AF44
    CMP #$02                    ; AF47
    BNE B0FC_AF5F               ; AF49
    JSR SpawnPlayer             ; AF4B
    JSR SpawnType1Object        ; AF4E
    JSR SpawnType2Object        ; AF51
    JSR SpawnType3Object        ; AF54
    JSR SpawnType6Object        ; AF57
    LDA #$43                    ; AF5A
    JSR SetStateMajor           ; AF5C
B0FC_AF5F:
    RTS                         ; AF5F
State43:
    LDA SwapBusy                ; AF60
    CMP #$05                    ; AF63
    BNE B0FC_AF77               ; AF65
    INC MatchFrame              ; AF67
    LDA MatchFrame              ; AF6A
    CMP #$40                    ; AF6D
    BCC B0FC_AFAA               ; AF6F
    LDA #$41                    ; AF71
    JSR SetStateMajor           ; AF73
    RTS                         ; AF76
B0FC_AF77:
    JSR UpdateTimeBar           ; AF77
    JSR SetSwapSpritePalettes   ; AF7A
    LDA $5700                   ; AF7D
    LDA DigitTens               ; AF80
    CMP LevelTarget             ; AF83
    BCC B0FC_AFAA               ; AF86
    LDA Level                   ; AF88
    CMP #$09                    ; AF8B
    BEQ B0FC_AF9D               ; AF8D
    INC Level                   ; AF8F
    LDA #$00                    ; AF92
    STA MatchedMoves            ; AF94
    STA DigitTens               ; AF97
    STA DigitOnes               ; AF9A
B0FC_AF9D:
    LDA LevelTarget             ; AF9D
    CMP #$09                    ; AFA0
    BEQ B0FC_AFA7               ; AFA2
    INC LevelTarget             ; AFA4
B0FC_AFA7:
    JSR DrawLevelAndTarget      ; AFA7
B0FC_AFAA:
    RTS                         ; AFAA
State44:
    LDA PadPressed              ; AFAB
    AND #$80                    ; AFAD
    BEQ B0FC_AFD1               ; AFAF
    LDA #$12                    ; AFB1
    STA SndRequest              ; AFB3
    LDA TitleChoice             ; AFB6
    BNE B0FC_AFC1               ; AFB9
    LDA #$45                    ; AFBB
    JSR SetStateMajor           ; AFBD
    RTS                         ; AFC0
B0FC_AFC1:
    LDA TitleChoice             ; AFC1
    CMP #$01                    ; AFC4
    BNE B0FC_AFCE               ; AFC6
    LDA #$48                    ; AFC8
    JSR SetStateMajor           ; AFCA
    RTS                         ; AFCD
B0FC_AFCE:
    JMP ReturnToMenu            ; AFCE
B0FC_AFD1:
    LDA PadPressed              ; AFD1
    AND #$01                    ; AFD3
    BEQ B0FC_AFE1               ; AFD5
    LDA TitleChoice             ; AFD7
    CMP #$02                    ; AFDA
    BCS B0FC_AFE1               ; AFDC
    INC TitleChoice             ; AFDE
B0FC_AFE1:
    LDA PadPressed              ; AFE1
    AND #$02                    ; AFE3
    BEQ B0FC_AFEF               ; AFE5
    LDA TitleChoice             ; AFE7
    BEQ B0FC_AFEF               ; AFEA
    DEC TitleChoice             ; AFEC
B0FC_AFEF:
    INC SavedValue              ; AFEF
    LDA SavedValue              ; AFF2
    CMP #$05                    ; AFF5
    BCC B0FC_B00D               ; AFF7
    LDA #$00                    ; AFF9
    STA SavedValue              ; AFFB
    LDA ListIndex               ; AFFE
    CMP #$07                    ; B001
    BCC B0FC_B00A               ; B003
    LDA #$FF                    ; B005
    STA ListIndex               ; B007
B0FC_B00A:
    INC ListIndex               ; B00A
B0FC_B00D:
    JSR AnimateTitleChoice      ; B00D
    RTS                         ; B010
State45:
    JSR ClearAllObjects         ; B011
    LDA #$02                    ; B014
    STA StageNumber             ; B016
    JSR LoadStage               ; B018
    JSR SpawnType5Object        ; B01B
    JSR ResetGameState          ; B01E
    LDA #$46                    ; B021
    JSR SetStateMajor           ; B023
    RTS                         ; B026
State46:
    LDA PadPressed              ; B027
    AND #$80                    ; B029
    BEQ B0FC_B037               ; B02B
    LDA #$12                    ; B02D
    STA SndRequest              ; B02F
    LDA #$47                    ; B032
    JSR SetStateMajor           ; B034
B0FC_B037:
    RTS                         ; B037
State47:
    LDA #$01                    ; B038
    STA StageNumber             ; B03A
    JSR LoadStage               ; B03C
    JSR ClearAllObjects         ; B03F
    JSR LoadDefaultSequence     ; B042
    LDA TitleChoice             ; B045
    STA PieceSet                ; B048
    JSR ResetGameState          ; B04B
    LDA #$00                    ; B04E
    STA TotalPoints+1           ; B050
    STA TotalPoints             ; B053
    LDA #$42                    ; B056
    JSR SetStateMajor           ; B058
    RTS                         ; B05B
State48:
    LDA #$03                    ; B05C
    STA StageNumber             ; B05E
    JSR LoadStage               ; B060
    JSR ClearAllObjects         ; B063
    JSR DrawRecordTable         ; B066
    JSR DrawResultValue         ; B069
    LDA #$49                    ; B06C
    JSR SetStateMajor           ; B06E
    RTS                         ; B071
State49:
    LDA PadPressed              ; B072
    AND #$80                    ; B074
    BEQ B0FC_B07D               ; B076
    LDA #$41                    ; B078
    JSR SetStateMajor           ; B07A
B0FC_B07D:
    RTS                         ; B07D
SpawnPlayer:
; record type 0 at X $50, Y $40 with SpawnObjectSlot0
    LDA #$00                    ; B07E
    STA SpawnType               ; B080
    LDA #$00                    ; B083
    STA SpawnAction             ; B085
    LDA #$00                    ; B088
    STA SpawnAnimSet            ; B08A
    LDA #$00                    ; B08D
    STA SpawnAngle              ; B08F
    LDA #$40                    ; B092
    STA SpawnY                  ; B094
    LDA #$00                    ; B097
    STA SpawnYHi                ; B099
    LDA #$50                    ; B09C
    STA SpawnX                  ; B09E
    LDA #$00                    ; B0A1
    STA SpawnXHi                ; B0A3
    LDA #$00                    ; B0A6
    STA SpawnHitClass           ; B0A8
    LDA #$00                    ; B0AB
    STA SpawnFlags              ; B0AD
    LDA #$FF                    ; B0B0
    STA SpawnHealth             ; B0B2
    LDA #$00                    ; B0B5
    STA SpawnDamage             ; B0B7
    LDA #$18                    ; B0BA
    STA SpawnProBank            ; B0BC
    LDA #$16                    ; B0BF
    STA SpawnFrameBank          ; B0C1
    LDA #$0A                    ; B0C4
    STA SpawnSpriteAttr         ; B0C6
    LDA #$00                    ; B0C9
    STA SpawnByte15             ; B0CB
    LDA #$02                    ; B0CE
    STA $04                     ; B0D0
    LDA #$0C                    ; B0D2
    STA $05                     ; B0D4
    JSR SpawnObjectSlot0        ; B0D6
    RTS                         ; B0D9
SpawnType1Object:
; object record type 1 at $0C02 with SpawnObjectSlots1to13
    LDA #$01                    ; B0DA
    STA SpawnType               ; B0DC
    LDA #$00                    ; B0DF
    STA SpawnAction             ; B0E1
    LDA #$00                    ; B0E4
    STA SpawnAnimSet            ; B0E6
    LDA #$00                    ; B0E9
    STA SpawnAngle              ; B0EB
    LDA #$00                    ; B0EE
    STA SpawnY                  ; B0F0
    STA SpawnYHi                ; B0F3
    STA SpawnX                  ; B0F6
    STA SpawnXHi                ; B0F9
    LDA #$00                    ; B0FC
    STA SpawnHitClass           ; B0FE
    LDA #$00                    ; B101
    STA SpawnFlags              ; B103
    LDA #$FF                    ; B106
    STA SpawnHealth             ; B108
    LDA #$00                    ; B10B
    STA SpawnDamage             ; B10D
    LDA #$18                    ; B110
    STA SpawnProBank            ; B112
    LDA #$16                    ; B115
    STA SpawnFrameBank          ; B117
    LDA #$0A                    ; B11A
    STA SpawnSpriteAttr         ; B11C
    LDA #$00                    ; B11F
    STA SpawnByte15             ; B121
    LDA #$02                    ; B124
    STA $04                     ; B126
    LDA #$0C                    ; B128
    STA $05                     ; B12A
    JSR SpawnObjectSlots1to13   ; B12C
    RTS                         ; B12F
SpawnType2Object:
; object record type 2 with SpawnObjectSlots1to13
    LDA #$02                    ; B130
    STA SpawnType               ; B132
    LDA #$00                    ; B135
    STA SpawnAction             ; B137
    LDA #$00                    ; B13A
    STA SpawnAnimSet            ; B13C
    LDA #$00                    ; B13F
    STA SpawnAngle              ; B141
    LDA #$00                    ; B144
    STA SpawnY                  ; B146
    STA SpawnX                  ; B149
    STA SpawnYHi                ; B14C
    STA SpawnXHi                ; B14F
    LDA #$00                    ; B152
    STA SpawnHitClass           ; B154
    LDA #$00                    ; B157
    STA SpawnFlags              ; B159
    LDA #$FF                    ; B15C
    STA SpawnHealth             ; B15E
    LDA #$00                    ; B161
    STA SpawnDamage             ; B163
    LDA #$18                    ; B166
    STA SpawnProBank            ; B168
    LDA #$16                    ; B16B
    STA SpawnFrameBank          ; B16D
    LDA #$2A                    ; B170
    STA SpawnSpriteAttr         ; B172
    LDA #$00                    ; B175
    STA SpawnByte15             ; B177
    LDA #$02                    ; B17A
    STA $04                     ; B17C
    LDA #$0C                    ; B17E
    STA $05                     ; B180
    JSR SpawnObjectSlots1to13   ; B182
    RTS                         ; B185
SpawnType3Object:
; object record type 3 with SpawnObjectSlots1to13
    LDA #$03                    ; B186
    STA SpawnType               ; B188
    LDA #$00                    ; B18B
    STA SpawnAction             ; B18D
    LDA #$00                    ; B190
    STA SpawnAnimSet            ; B192
    LDA #$00                    ; B195
    STA SpawnAngle              ; B197
    LDA #$00                    ; B19A
    STA SpawnY                  ; B19C
    STA SpawnX                  ; B19F
    STA SpawnYHi                ; B1A2
    STA SpawnXHi                ; B1A5
    LDA #$00                    ; B1A8
    STA SpawnHitClass           ; B1AA
    LDA #$00                    ; B1AD
    STA SpawnFlags              ; B1AF
    LDA #$FF                    ; B1B2
    STA SpawnHealth             ; B1B4
    LDA #$00                    ; B1B7
    STA SpawnDamage             ; B1B9
    LDA #$18                    ; B1BC
    STA SpawnProBank            ; B1BE
    LDA #$16                    ; B1C1
    STA SpawnFrameBank          ; B1C3
    LDA #$2A                    ; B1C6
    STA SpawnSpriteAttr         ; B1C8
    LDA #$00                    ; B1CB
    STA SpawnByte15             ; B1CD
    LDA #$02                    ; B1D0
    STA $04                     ; B1D2
    LDA #$0C                    ; B1D4
    STA $05                     ; B1D6
    JSR SpawnObjectSlots1to13   ; B1D8
    RTS                         ; B1DB
SpawnType6Object:
; object record type 6 with SpawnObjectSlots1to13
    LDA #$06                    ; B1DC
    STA SpawnType               ; B1DE
    LDA #$00                    ; B1E1
    STA SpawnAction             ; B1E3
    LDA #$00                    ; B1E6
    STA SpawnAnimSet            ; B1E8
    LDA #$00                    ; B1EB
    STA SpawnAngle              ; B1ED
    LDA #$50                    ; B1F0
    STA SpawnY                  ; B1F2
    LDA #$20                    ; B1F5
    STA SpawnX                  ; B1F7
    LDA #$00                    ; B1FA
    STA SpawnYHi                ; B1FC
    STA SpawnXHi                ; B1FF
    LDA #$00                    ; B202
    STA SpawnHitClass           ; B204
    LDA #$00                    ; B207
    STA SpawnFlags              ; B209
    LDA #$FF                    ; B20C
    STA SpawnHealth             ; B20E
    LDA #$00                    ; B211
    STA SpawnDamage             ; B213
    LDA #$18                    ; B216
    STA SpawnProBank            ; B218
    LDA #$16                    ; B21B
    STA SpawnFrameBank          ; B21D
    LDA #$42                    ; B220
    STA SpawnSpriteAttr         ; B222
    LDA #$00                    ; B225
    STA SpawnByte15             ; B227
    LDA #$02                    ; B22A
    STA $04                     ; B22C
    LDA #$0C                    ; B22E
    STA $05                     ; B230
    JSR SpawnObjectSlots1to13   ; B232
    RTS                         ; B235
SpawnType4Object:
; object record type 4 with SpawnObjectSlots1to13 (State41, the title)
    LDA #$04                    ; B236
    STA SpawnType               ; B238
    LDA #$00                    ; B23B
    STA SpawnAction             ; B23D
    STA SpawnAnimSet            ; B240
    STA SpawnAngle              ; B243
    STA SpawnY                  ; B246
    STA SpawnX                  ; B249
    STA SpawnYHi                ; B24C
    STA SpawnXHi                ; B24F
    LDA #$00                    ; B252
    STA SpawnHitClass           ; B254
    LDA #$00                    ; B257
    STA SpawnFlags              ; B259
    LDA #$FF                    ; B25C
    STA SpawnHealth             ; B25E
    LDA #$00                    ; B261
    STA SpawnDamage             ; B263
    LDA #$18                    ; B266
    STA SpawnProBank            ; B268
    LDA #$16                    ; B26B
    STA SpawnFrameBank          ; B26D
    LDA #$0A                    ; B270
    STA SpawnSpriteAttr         ; B272
    LDA #$00                    ; B275
    STA SpawnByte15             ; B277
    LDA #$02                    ; B27A
    STA $04                     ; B27C
    LDA #$0C                    ; B27E
    STA $05                     ; B280
    JSR SpawnObjectSlots1to13   ; B282
    RTS                         ; B285
SpawnType5Object:
; object record type 5 at X $70, Y $48 with SpawnObjectSlots1to13 (State45, the piece selection)
    LDA #$05                    ; B286
    STA SpawnType               ; B288
    LDA #$00                    ; B28B
    STA SpawnAction             ; B28D
    STA SpawnAnimSet            ; B290
    STA SpawnAngle              ; B293
    STA SpawnYHi                ; B296
    STA SpawnXHi                ; B299
    LDA #$48                    ; B29C
    STA SpawnY                  ; B29E
    LDA #$70                    ; B2A1
    STA SpawnX                  ; B2A3
    LDA #$00                    ; B2A6
    STA SpawnHitClass           ; B2A8
    LDA #$00                    ; B2AB
    STA SpawnFlags              ; B2AD
    LDA #$FF                    ; B2B0
    STA SpawnHealth             ; B2B2
    LDA #$00                    ; B2B5
    STA SpawnDamage             ; B2B7
    LDA #$18                    ; B2BA
    STA SpawnProBank            ; B2BC
    LDA #$16                    ; B2BF
    STA SpawnFrameBank          ; B2C1
    LDA #$0A                    ; B2C4
    STA SpawnSpriteAttr         ; B2C6
    LDA #$00                    ; B2C9
    STA SpawnByte15             ; B2CB
    LDA #$02                    ; B2CE
    STA $04                     ; B2D0
    LDA #$0C                    ; B2D2
    STA $05                     ; B2D4
    JSR SpawnObjectSlots1to13   ; B2D6
    RTS                         ; B2D9
LoadDefaultSequence:
; copies 50 bytes from table $B628 to the list at $05BF (read in order by the State42 code at $B2F9)
    LDY #$00                    ; B2DA
B0FC_B2DC:
    LDA B0FC_B628,Y             ; B2DC
    STA Board,Y                 ; B2DF
    INY                         ; B2E2
    CPY #$32                    ; B2E3
    BCS B0FC_B2EA               ; B2E5
    JMP B0FC_B2DC               ; B2E7
B0FC_B2EA:
    RTS                         ; B2EA
B0FC_B2EB:
    LDA #$02                    ; B2EB
    STA BoardDrawState          ; B2ED
    LDA #$01                    ; B2F0
    STA Level                   ; B2F2
    JSR DrawLevelAndTarget      ; B2F5
    RTS                         ; B2F8
DrawNextBoardCell:
; State42: piece of cell $0572 to $0571, next cell; GetCellAddressAndTiles and queues its 2 x 2 block, ends the frame; after cell 49 $0575 = 2, level $05A4 = 1, DrawLevelAndTarget
    LDA BoardDrawState          ; B2F9
    BNE B0FC_B303               ; B2FC
    LDA #$01                    ; B2FE
    STA BoardDrawState          ; B300
B0FC_B303:
    LDA FirstCell               ; B303
    TAY                         ; B306
    LDA Board,Y                 ; B307
    STA FirstPiece              ; B30A
    INY                         ; B30D
    CPY #$32                    ; B30E
    BCS B0FC_B2EB               ; B310
    TYA                         ; B312
    STA FirstCell               ; B313
    STA FirstTargetX            ; B316
    LDA #$01                    ; B319
    STA CellPpuAddr             ; B31B
    LDA #$CC                    ; B31E
    STA CellPpuAddr+1           ; B320
    JSR GetCellAddressAndTiles  ; B323
    LDA CellPpuAddr+1           ; B326
    STA $02                     ; B329
    LDA CellPpuAddr             ; B32B
    STA $03                     ; B32E
    LDA #$02                    ; B330
    STA $06                     ; B332
    STA $07                     ; B334
    JSR QueueScreenBlockX2      ; B336
    LDA NMIFlag                 ; B339
    AND #$7F                    ; B33B
    STA NMIFlag                 ; B33D
    JSR WaitNMI                 ; B33F
    RTS                         ; B342
B0FC_B343:
; data region $1F9343-$1F9343 (table): bank 0FC $B343: the low byte of entry 0 of the piece tile offset table of piece set 0 (words), read by LDA $B343,Y at $ADF6 in GetPieceTileOffset (Y = 2 x piece) and at $B3AE (Y = 2 x FirstPiece, ASL A / TAY at $B3A7) when PieceSet is 0. Recordings read its high byte $B344, which only LDA $B344,Y at $ADFC/$B3B3 with Y = 0 reaches (Y is even), so the load before it read $B343. Its own read flag is also the dummy read after the RTS at $B342
    .byte $C0
B0FC_B344:
    .byte $0B,$C4,$0B,$C8,$0B,$CC,$0B,$D0,$0B,$D4,$0B
B0FC_B34F:
    .byte $D8
B0FC_B350:
    .byte $0B,$DC,$0B,$E0,$0B,$E4,$0B,$E8,$0B,$EC,$0B
B0FC_B35B:
    .byte $56
B0FC_B35C:
    .byte $0B,$5A,$0B,$5E,$0B,$62,$0B,$66,$0B,$6A,$0B
GetCellAddressAndTiles:
; cell $0574 -> PPU address $056F/$0570 (rows $C0 apart, columns 6), $0573 = row; tile offset of piece $0571 for set $05A7 into $04/$05
    LDA FirstTargetX            ; B367
    CMP #$08                    ; B36A
    BCC B0FC_B38E               ; B36C
    LDA FirstTargetX            ; B36E
    SEC                         ; B371
    SBC #$07                    ; B372
    STA FirstTargetX            ; B374
    INC FirstTargetY            ; B377
    LDA CellPpuAddr+1           ; B37A
    CLC                         ; B37D
    ADC #$C0                    ; B37E
    STA CellPpuAddr+1           ; B380
    LDA CellPpuAddr             ; B383
    ADC #$00                    ; B386
    STA CellPpuAddr             ; B388
    JMP GetCellAddressAndTiles  ; B38B
B0FC_B38E:
    LDA CellPpuAddr+1           ; B38E
    CLC                         ; B391
    ADC #$06                    ; B392
    STA CellPpuAddr+1           ; B394
    LDA CellPpuAddr             ; B397
    ADC #$00                    ; B39A
    STA CellPpuAddr             ; B39C
    DEC FirstTargetX            ; B39F
    BNE B0FC_B38E               ; B3A2
    LDA FirstPiece              ; B3A4
    ASL A                       ; B3A7
    TAY                         ; B3A8
    LDA PieceSet                ; B3A9
    BNE B0FC_B3B9               ; B3AC
    LDA B0FC_B343,Y             ; B3AE
    STA $04                     ; B3B1
    LDA B0FC_B344,Y             ; B3B3
    STA $05                     ; B3B6
    RTS                         ; B3B8
B0FC_B3B9:
    LDA PieceSet                ; B3B9
    CMP #$01                    ; B3BC
    BNE B0FC_B3CB               ; B3BE
    LDA B0FC_B34F,Y             ; B3C0
    STA $04                     ; B3C3
    LDA B0FC_B350,Y             ; B3C5
    STA $05                     ; B3C8
    RTS                         ; B3CA
B0FC_B3CB:
    LDA B0FC_B35B,Y             ; B3CB
    STA $04                     ; B3CE
    LDA B0FC_B35C,Y             ; B3D0
    STA $05                     ; B3D3
    RTS                         ; B3D5
ResetGameState:
; clears about 30 game variables ($0572-$05A5, $067A/$067B); $057D = $057E = 6, $05A6 = 3
    LDA #$00                    ; B3D6
    STA MatchedMoves            ; B3D8
    STA FirstCell               ; B3DB
    STA FirstTargetX            ; B3DE
    STA FirstTargetY            ; B3E1
    STA PieceGrabbed            ; B3E4
    STA BoardDrawState          ; B3E7
    STA SwapBusy                ; B3EA
    STA PlayPhase               ; B3ED
    STA CursorCol               ; B3F0
    STA CursorRow               ; B3F3
    STA FirstMoveDir            ; B3F6
    STA SecondMoveDir           ; B3F9
    STA MatchFrame              ; B3FC
    STA ListIndex               ; B3FF
    STA TitleChoice             ; B402
    STA SavedValue              ; B405
    STA IndexSave               ; B408
    STA MatchPending            ; B40B
    STA FlashRunning            ; B40E
    STA TimeBarTile             ; B411
    STA TimeBarLength           ; B414
    STA ChancesLost             ; B417
    STA ScoreDigits             ; B41A
    STA ScoreDigits+1           ; B41D
    STA ScoreDigits+2           ; B420
    STA ScoreDigits+3           ; B423
    STA PiecesMatched           ; B426
    STA FirstPieceMoving        ; B429
    STA SecondPieceMoving       ; B42C
    LDA #$06                    ; B42F
    STA SwapPiece1              ; B431
    STA SwapPiece2              ; B434
    LDA #$03                    ; B437
    STA LevelTarget             ; B439
    RTS                         ; B43C
SetSwapSpritePalettes:
; sprite palette 0 ($0411-$0413) from piece $057D and palette 1 ($0415-$0417) from piece $057E, table by set $05A7 ($B65A, $B676, $B68E)
    LDA PieceSet                ; B43D
    BNE B0FC_B473               ; B440
    LDA SwapPiece1              ; B442
    ASL A                       ; B445
    ASL A                       ; B446
    TAY                         ; B447
    LDA B0FC_B65A,Y             ; B448
    STA PaletteBytes+17         ; B44B
    LDA B0FC_B65B,Y             ; B44E
    STA PaletteBytes+18         ; B451
    LDA B0FC_B65C,Y             ; B454
    STA PaletteBytes+19         ; B457
    LDA SwapPiece2              ; B45A
    ASL A                       ; B45D
    ASL A                       ; B45E
    TAY                         ; B45F
    LDA B0FC_B65A,Y             ; B460
    STA PaletteBytes+21         ; B463
    LDA B0FC_B65B,Y             ; B466
    STA PaletteBytes+22         ; B469
    LDA B0FC_B65C,Y             ; B46C
    STA PaletteBytes+23         ; B46F
    RTS                         ; B472
B0FC_B473:
    LDA PieceSet                ; B473
    CMP #$01                    ; B476
    BNE B0FC_B4AB               ; B478
    LDA SwapPiece1              ; B47A
    ASL A                       ; B47D
    ASL A                       ; B47E
    TAY                         ; B47F
    LDA B0FC_B676,Y             ; B480
    STA PaletteBytes+17         ; B483
    LDA B0FC_B677,Y             ; B486
    STA PaletteBytes+18         ; B489
    LDA B0FC_B678,Y             ; B48C
    STA PaletteBytes+19         ; B48F
    LDA SwapPiece2              ; B492
    ASL A                       ; B495
    ASL A                       ; B496
    TAY                         ; B497
    LDA B0FC_B676,Y             ; B498
    STA PaletteBytes+21         ; B49B
    LDA B0FC_B677,Y             ; B49E
    STA PaletteBytes+22         ; B4A1
    LDA B0FC_B678,Y             ; B4A4
    STA PaletteBytes+23         ; B4A7
    RTS                         ; B4AA
B0FC_B4AB:
    LDA SwapPiece1              ; B4AB
    ASL A                       ; B4AE
    ASL A                       ; B4AF
    TAY                         ; B4B0
    LDA B0FC_B68E,Y             ; B4B1
    STA PaletteBytes+17         ; B4B4
    LDA B0FC_B68F,Y             ; B4B7
    STA PaletteBytes+18         ; B4BA
    LDA B0FC_B690,Y             ; B4BD
    STA PaletteBytes+19         ; B4C0
    LDA SwapPiece2              ; B4C3
    ASL A                       ; B4C6
    ASL A                       ; B4C7
    TAY                         ; B4C8
    LDA B0FC_B68E,Y             ; B4C9
    STA PaletteBytes+21         ; B4CC
    LDA B0FC_B68F,Y             ; B4CF
    STA PaletteBytes+22         ; B4D2
    LDA B0FC_B690,Y             ; B4D5
    STA PaletteBytes+23         ; B4D8
    RTS                         ; B4DB
B0FC_B4DC:
    JSR ShowGameOver            ; B4DC
    JSR EnterScoreInRecordTable ; B4DF
    RTS                         ; B4E2
UpdateTimeBar:
; every 9 frames steps the bar end through 8 tiles ($B6A5) at PPU $0158 + 2 * $059C; after each cycle the bar grows ($059C); at 16 LoseChance, after the third ShowGameOver and EnterScoreInRecordTable
    INC TimeBarTick             ; B4E3
    LDA TimeBarTick             ; B4E6
    CMP #$09                    ; B4E9
    BCC B0FC_B55E               ; B4EB
    LDA #$00                    ; B4ED
    STA TimeBarTick             ; B4EF
    LDA TimeBarTile             ; B4F2
    CMP #$07                    ; B4F5
    BCC B0FC_B517               ; B4F7
    LDA #$FF                    ; B4F9
    STA TimeBarTile             ; B4FB
    LDA TimeBarLength           ; B4FE
    CMP #$10                    ; B501
    BCC B0FC_B514               ; B503
    LDA ChancesLost             ; B505
    CMP #$03                    ; B508
    BCS B0FC_B4DC               ; B50A
    JSR LoseChance              ; B50C
    LDA #$FF                    ; B50F
    STA TimeBarLength           ; B511
B0FC_B514:
    INC TimeBarLength           ; B514
B0FC_B517:
    INC TimeBarTile             ; B517
    LDA TimeBarTile             ; B51A
    ASL A                       ; B51D
    TAY                         ; B51E
    LDA B0FC_B6A5,Y             ; B51F
    STA $05                     ; B522
    LDA B0FC_B6A6,Y             ; B524
    STA $04                     ; B527
    LDA #$58                    ; B529
    STA $02                     ; B52B
    LDA #$01                    ; B52D
    STA $03                     ; B52F
    LDA TimeBarLength           ; B531
    STA TimeBarColumn           ; B534
B0FC_B537:
    LDA TimeBarColumn           ; B537
    BEQ B0FC_B555               ; B53A
    LDA $02                     ; B53C
    CLC                         ; B53E
    ADC #$02                    ; B53F
    STA $02                     ; B541
    STA TimeBarEndPpu           ; B543
    LDA $03                     ; B546
    ADC #$00                    ; B548
    STA $03                     ; B54A
    STA TimeBarEndPpu+1         ; B54C
    DEC TimeBarColumn           ; B54F
    JMP B0FC_B537               ; B552
B0FC_B555:
    LDA #$01                    ; B555
    STA $06                     ; B557
    STA $07                     ; B559
    JSR QueueScreenBlockX2      ; B55B
B0FC_B55E:
    RTS                         ; B55E
LoseChance:
; queues the 20 x 1 tile row for chances lost $059E (table $B6B7) at PPU $0152, $059E + 1
    LDA ChancesLost             ; B55F
    ASL A                       ; B562
    TAY                         ; B563
    LDA B0FC_B6B7,Y             ; B564
    STA $05                     ; B567
    LDA B0FC_B6B8,Y             ; B569
    STA $04                     ; B56C
    LDA #$52                    ; B56E
    STA $02                     ; B570
    LDA #$01                    ; B572
    STA $03                     ; B574
    LDA #$14                    ; B576
    STA $06                     ; B578
    LDA #$01                    ; B57A
    STA $07                     ; B57C
    JSR QueueScreenBlockX2      ; B57E
    INC ChancesLost             ; B581
    RTS                         ; B584
AnimateTitleChoice:
; title: choice $0590 0 AnimatePlayButton, 1 AnimateScoreButton, else the EXIT button frame $058F at PPU $04AC/$04B4
    LDA TitleChoice             ; B585
    BNE B0FC_B58E               ; B588
    JSR AnimatePlayButton       ; B58A
    RTS                         ; B58D
B0FC_B58E:
    LDA TitleChoice             ; B58E
    CMP #$01                    ; B591
    BNE B0FC_B599               ; B593
    JSR AnimateScoreButton      ; B595
    RTS                         ; B598
B0FC_B599:
    LDA ListIndex               ; B599
    ASL A                       ; B59C
    TAY                         ; B59D
    LDA B0FC_B6FF,Y             ; B59E
    STA $05                     ; B5A1
    LDA B0FC_B700,Y             ; B5A3
    STA $04                     ; B5A6
    LDA #$04                    ; B5A8
    STA $03                     ; B5AA
    LDA #$AC                    ; B5AC
    STA $02                     ; B5AE
    LDA #$04                    ; B5B0
    STA $06                     ; B5B2
    LDA #$06                    ; B5B4
    STA $07                     ; B5B6
    JSR QueueScreenBlockX2      ; B5B8
    LDA ListIndex               ; B5BB
    ASL A                       ; B5BE
    TAY                         ; B5BF
    LDA B0FC_B6FF,Y             ; B5C0
    STA $05                     ; B5C3
    LDA B0FC_B700,Y             ; B5C5
    STA $04                     ; B5C8
    LDA #$04                    ; B5CA
    STA $03                     ; B5CC
    LDA #$AC                    ; B5CE
    STA $02                     ; B5D0
    LDA #$04                    ; B5D2
    STA $06                     ; B5D4
    LDA #$06                    ; B5D6
    STA $07                     ; B5D8
    JSR QueueScreenBlockX2_2    ; B5DA
    JSR WaitFrameRunObjects     ; B5DD
    LDA ListIndex               ; B5E0
    ASL A                       ; B5E3
    TAY                         ; B5E4
    LDA B0FC_B70F,Y             ; B5E5
    STA $05                     ; B5E8
    LDA B0FC_B710,Y             ; B5EA
    STA $04                     ; B5ED
    LDA #$04                    ; B5EF
    STA $03                     ; B5F1
    LDA #$B4                    ; B5F3
    STA $02                     ; B5F5
    LDA #$04                    ; B5F7
    STA $06                     ; B5F9
    LDA #$06                    ; B5FB
    STA $07                     ; B5FD
    JSR QueueScreenBlockX2      ; B5FF
    LDA ListIndex               ; B602
    ASL A                       ; B605
    TAY                         ; B606
    LDA B0FC_B70F,Y             ; B607
    STA $05                     ; B60A
    LDA B0FC_B710,Y             ; B60C
    STA $04                     ; B60F
    LDA #$04                    ; B611
    STA $03                     ; B613
    LDA #$B4                    ; B615
    STA $02                     ; B617
    LDA #$04                    ; B619
    STA $06                     ; B61B
    LDA #$06                    ; B61D
    STA $07                     ; B61F
    JSR QueueScreenBlockX2_2    ; B621
    JSR WaitFrameRunObjects     ; B624
    RTS                         ; B627
B0FC_B628:
; data region $1F9628-$1F9628 (table): bank 0FC $B628: byte 0 ($05) of the 50-byte default sequence that LoadDefaultSequence copies to $05BF: LDA $B628,Y at $B2DC with Y = 0-49 (LDY #$00 at $B2DA, INY in the loop); the other 49 bytes were read in recordings. Its own read flag is also the dummy read after the RTS at $B627
    .byte $05,$01,$01,$04,$04,$02,$00,$02,$02,$03,$01,$05,$02,$05,$03,$03
    .byte $02,$02,$03,$05,$00,$04,$00,$05,$03,$01,$03,$05,$05,$05,$00,$04
    .byte $02,$04,$01,$00,$02,$05,$04,$03,$01,$03,$02,$04,$02,$01,$00,$05
    .byte $03,$3C
B0FC_B65A:
    .byte $0E
B0FC_B65B:
    .byte $3B
B0FC_B65C:
    .byte $20,$3C,$0E,$16,$20,$3C,$0E,$27,$20,$3C,$0E,$28,$20,$3C,$0E,$12
    .byte $20,$3C,$0E,$2A,$20,$3C,$0E,$3B,$20
; data region $1F9675-$1F9675 (table): bank 0FC: 4th byte of entry 6 (the last) of the 4-byte piece palette entries at $B65A (piece set 0, 7 entries up to the set-1 table $B676), which SetSwapSpritePalettes $B43D does not read (it reads bytes 0-2 of each; the 4th bytes of the other entries are table gaps)
    .byte $3C
B0FC_B676:
    .byte $0E
B0FC_B677:
    .byte $16
B0FC_B678:
    .byte $37,$3C,$0E,$16,$2A,$3C,$0E,$27,$37,$3C,$0E,$28,$20,$3C,$0E,$28
    .byte $20,$3C,$0E,$35,$2A
; data region $1F968D-$1F968D (table): bank 0FC: 4th byte of entry 5 (the last) of the 4-byte piece palette entries at $B676 (piece set 1, 6 entries up to the set-2 table $B68E), not read by SetSwapSpritePalettes, like the 4th byte of every entry
    .byte $3C
B0FC_B68E:
    .byte $0E
B0FC_B68F:
    .byte $27
B0FC_B690:
    .byte $37,$3C,$0E,$35,$37,$3C,$0E,$24,$37,$3C,$0E,$16,$37,$3C,$0E,$28
    .byte $38,$3C,$0E,$35,$24
B0FC_B6A5:
    .byte $0A
B0FC_B6A6:
    .byte $D6,$0A,$D8,$0A,$DA,$0A,$DC,$0A,$DE,$0A,$E0,$0A,$E2,$0A,$E4
; data region $1F96B5-$1F96B6 (unused): bank 0FC: entry 8 ($0AE6, next in the $0AD6, $0AD8 ... series) of the screen offset table $B6A5 (9 entries, high byte first, up to the table $B6B7); the time bar code reads it with TimeBarTile * 2 at $B51F, and TimeBarTile only reaches 7 ($B4F5 CMP #$07 / BCC before INC, else $FF and INC to 0)
    .byte $0A,$E6
B0FC_B6B7:
    .byte $0A
B0FC_B6B8:
    .byte $16,$0A,$56,$0A,$96
; data region $1F96BD-$1F96BE (unused): bank 0FC: entry 3 ($0AD6, next in the $0A16, $0A56, $0A96 series) of the screen offset table $B6B7 (4 entries up to the table $B6BF); LoseChance $B564 reads it with ChancesLost * 2, and it is only called while ChancesLost < 3 ($B505-$B50C)
    .byte $0A,$D6
B0FC_B6BF:
    .byte $08
B0FC_B6C0:
    .byte $00,$08,$10,$08,$20,$08,$30,$09,$80,$08,$30,$08,$20,$08,$10
B0FC_B6CF:
    .byte $08
B0FC_B6D0:
    .byte $08,$08,$18,$08,$28,$08,$38,$09,$88,$08,$38,$08,$28,$08,$18
B0FC_B6DF:
    .byte $09
B0FC_B6E0:
    .byte $90,$09,$A0,$09,$B0,$0B,$00,$0B,$10,$0B,$00,$09,$B0,$09,$A0
B0FC_B6EF:
    .byte $09
B0FC_B6F0:
    .byte $98,$09,$A8,$09,$B8,$0B,$08,$0B,$18,$0B,$08,$09,$B8,$09,$A8
B0FC_B6FF:
    .byte $0B
B0FC_B700:
    .byte $20,$0B,$30,$0C,$80,$0C,$90,$0C,$A0,$0C,$90,$0C,$80,$0B,$30
B0FC_B70F:
    .byte $0B
B0FC_B710:
    .byte $28,$0B,$38,$0C,$88,$0C,$98,$0C,$A8,$0C,$98,$0C,$88,$0B,$38
WaitFrameRunObjects:
; keeps X and Y; with NMIFlag bit 7 set runs ClrACTFun, AllEVTCVTFun, AllEVTPosiFun, AllEVTActFunBanked and DrawObjects, then WaitNMI
    TXA                         ; B71F
    PHA                         ; B720
    TYA                         ; B721
    PHA                         ; B722
    LDA NMIFlag                 ; B723
    ORA #$80                    ; B725
    STA NMIFlag                 ; B727
    JSR ClrACTFun               ; B729
    JSR AllEVTCVTFun            ; B72C
    JSR AllEVTPosiFun           ; B72F
    JSR AllEVTActFunBanked      ; B732
    JSR DrawObjects             ; B735
    LDA NMIFlag                 ; B738
    AND #$7F                    ; B73A
    STA NMIFlag                 ; B73C
    JSR WaitNMI                 ; B73E
    LDA NMIFlag                 ; B741
    ORA #$80                    ; B743
    STA NMIFlag                 ; B745
    JSR ClrACTFun               ; B747
    PLA                         ; B74A
    TAY                         ; B74B
    PLA                         ; B74C
    TAX                         ; B74D
    RTS                         ; B74E
AnimatePlayButton:
; frame $058F of the PLAY button: two 4 x 6 blocks (tables $B6BF, $B6CF) at PPU $0504/$050C, on both nametables
    LDA ListIndex               ; B74F
    ASL A                       ; B752
    TAY                         ; B753
    LDA B0FC_B6BF,Y             ; B754
    STA $05                     ; B757
    LDA B0FC_B6C0,Y             ; B759
    STA $04                     ; B75C
    LDA #$05                    ; B75E
    STA $03                     ; B760
    LDA #$04                    ; B762
    STA $02                     ; B764
    LDA #$04                    ; B766
    STA $06                     ; B768
    LDA #$06                    ; B76A
    STA $07                     ; B76C
    JSR QueueScreenBlockX2      ; B76E
    LDA ListIndex               ; B771
    ASL A                       ; B774
    TAY                         ; B775
    LDA B0FC_B6BF,Y             ; B776
    STA $05                     ; B779
    LDA B0FC_B6C0,Y             ; B77B
    STA $04                     ; B77E
    LDA #$05                    ; B780
    STA $03                     ; B782
    LDA #$04                    ; B784
    STA $02                     ; B786
    LDA #$04                    ; B788
    STA $06                     ; B78A
    LDA #$06                    ; B78C
    STA $07                     ; B78E
    JSR QueueScreenBlockX2_2    ; B790
    JSR WaitFrameRunObjects     ; B793
    LDA ListIndex               ; B796
    ASL A                       ; B799
    TAY                         ; B79A
    LDA B0FC_B6CF,Y             ; B79B
    STA $05                     ; B79E
    LDA B0FC_B6D0,Y             ; B7A0
    STA $04                     ; B7A3
    LDA #$05                    ; B7A5
    STA $03                     ; B7A7
    LDA #$0C                    ; B7A9
    STA $02                     ; B7AB
    LDA #$04                    ; B7AD
    STA $06                     ; B7AF
    LDA #$06                    ; B7B1
    STA $07                     ; B7B3
    JSR QueueScreenBlockX2      ; B7B5
    LDA ListIndex               ; B7B8
    ASL A                       ; B7BB
    TAY                         ; B7BC
    LDA B0FC_B6CF,Y             ; B7BD
    STA $05                     ; B7C0
    LDA B0FC_B6D0,Y             ; B7C2
    STA $04                     ; B7C5
    LDA #$05                    ; B7C7
    STA $03                     ; B7C9
    LDA #$0C                    ; B7CB
    STA $02                     ; B7CD
    LDA #$04                    ; B7CF
    STA $06                     ; B7D1
    LDA #$06                    ; B7D3
    STA $07                     ; B7D5
    JSR QueueScreenBlockX2_2    ; B7D7
    JSR WaitFrameRunObjects     ; B7DA
    RTS                         ; B7DD
AnimateScoreButton:
; frame $058F of the SCORE button: two 4 x 6 blocks (tables $B6DF, $B6EF) at PPU $0418/$0420, on both nametables
    LDA ListIndex               ; B7DE
    ASL A                       ; B7E1
    TAY                         ; B7E2
    LDA B0FC_B6DF,Y             ; B7E3
    STA $05                     ; B7E6
    LDA B0FC_B6E0,Y             ; B7E8
    STA $04                     ; B7EB
    LDA #$04                    ; B7ED
    STA $03                     ; B7EF
    LDA #$18                    ; B7F1
    STA $02                     ; B7F3
    LDA #$04                    ; B7F5
    STA $06                     ; B7F7
    LDA #$06                    ; B7F9
    STA $07                     ; B7FB
    JSR QueueScreenBlockX2      ; B7FD
    LDA ListIndex               ; B800
    ASL A                       ; B803
    TAY                         ; B804
    LDA B0FC_B6DF,Y             ; B805
    STA $05                     ; B808
    LDA B0FC_B6E0,Y             ; B80A
    STA $04                     ; B80D
    LDA #$04                    ; B80F
    STA $03                     ; B811
    LDA #$18                    ; B813
    STA $02                     ; B815
    LDA #$04                    ; B817
    STA $06                     ; B819
    LDA #$06                    ; B81B
    STA $07                     ; B81D
    JSR QueueScreenBlockX2_2    ; B81F
    JSR WaitFrameRunObjects     ; B822
    LDA ListIndex               ; B825
    ASL A                       ; B828
    TAY                         ; B829
    LDA B0FC_B6EF,Y             ; B82A
    STA $05                     ; B82D
    LDA B0FC_B6F0,Y             ; B82F
    STA $04                     ; B832
    LDA #$04                    ; B834
    STA $03                     ; B836
    LDA #$20                    ; B838
    STA $02                     ; B83A
    LDA #$04                    ; B83C
    STA $06                     ; B83E
    LDA #$06                    ; B840
    STA $07                     ; B842
    JSR QueueScreenBlockX2      ; B844
    LDA ListIndex               ; B847
    ASL A                       ; B84A
    TAY                         ; B84B
    LDA B0FC_B6EF,Y             ; B84C
    STA $05                     ; B84F
    LDA B0FC_B6F0,Y             ; B851
    STA $04                     ; B854
    LDA #$04                    ; B856
    STA $03                     ; B858
    LDA #$20                    ; B85A
    STA $02                     ; B85C
    LDA #$04                    ; B85E
    STA $06                     ; B860
    LDA #$06                    ; B862
    STA $07                     ; B864
    JSR QueueScreenBlockX2_2    ; B866
    JSR WaitFrameRunObjects     ; B869
    RTS                         ; B86C
DrawLevelAndTarget:
; QueueDigitTile: level $05A4 at PPU $04CC, target $05A6 at $064A, count $05A5 as two digits at $058A/$058C
    LDA #$CC                    ; B86D
    STA $02                     ; B86F
    LDA #$04                    ; B871
    STA $03                     ; B873
    LDA Level                   ; B875
    JSR QueueDigitTile          ; B878
    LDA #$4A                    ; B87B
    STA $02                     ; B87D
    LDA #$06                    ; B87F
    STA $03                     ; B881
    LDA LevelTarget             ; B883
    JSR QueueDigitTile          ; B886
    LDA MatchedMoves            ; B889
    STA DigitOnes               ; B88C
    LDA #$00                    ; B88F
    STA DigitTens               ; B891
    JSR SplitTensDigit          ; B894
    LDA #$8A                    ; B897
    STA $02                     ; B899
    LDA #$05                    ; B89B
    STA $03                     ; B89D
    LDA DigitTens               ; B89F
    JSR QueueDigitTile          ; B8A2
    LDA #$8C                    ; B8A5
    STA $02                     ; B8A7
    LDA #$05                    ; B8A9
    STA $03                     ; B8AB
    LDA DigitOnes               ; B8AD
    JSR QueueDigitTile          ; B8B0
    RTS                         ; B8B3
EraseTimeBarSegment:
; 3 x 1 tiles from screen offset $0A9C to PPU ($02); $059A = 0
    LDA #$9C                    ; B8B4
    STA $04                     ; B8B6
    LDA #$0A                    ; B8B8
    STA $05                     ; B8BA
    LDA #$03                    ; B8BC
    STA $06                     ; B8BE
    LDA #$01                    ; B8C0
    STA $07                     ; B8C2
    JSR QueueScreenBlockX2      ; B8C4
    LDA #$00                    ; B8C7
    STA TimeBarTile             ; B8C9
    RTS                         ; B8CC
SpawnPauseObject:
; called by HandlePause ($E8F6) when Start pauses: record $0C02 type 7 at $0C06 = $88, $0C08 = $98, SpawnObjectSlots1to13
; data region $1F98CD-$1F98CD (code): bank 0FC $B8CD: the opcode of LDY #$00 at $B8CD, the entry of the routine that JSR $B8CD at $E8F6 (decoded code in bank 0FF) calls; the next line holds the rest. Its only read flag is the dummy read after the RTS at $B8CC
    LDY #$00                    ; B8CD
    LDA #$07                    ; B8CF
    STA SpawnType               ; B8D1
    LDA #$00                    ; B8D4
    STA SpawnAction             ; B8D6
    LDA #$00                    ; B8D9
    STA SpawnAnimSet            ; B8DB
    LDA #$00                    ; B8DE
    STA SpawnAngle              ; B8E0
    LDA #$88                    ; B8E3
    STA SpawnY                  ; B8E5
    LDA #$00                    ; B8E8
    STA SpawnYHi                ; B8EA
    LDA #$98                    ; B8ED
    STA SpawnX                  ; B8EF
    LDA #$00                    ; B8F2
    STA SpawnXHi                ; B8F4
    LDA #$00                    ; B8F7
    STA SpawnHitClass           ; B8F9
    LDA #$00                    ; B8FC
    STA SpawnFlags              ; B8FE
    LDA #$FF                    ; B901
    STA SpawnHealth             ; B903
    LDA #$00                    ; B906
    STA SpawnDamage             ; B908
    LDA #$18                    ; B90B
    STA SpawnProBank            ; B90D
    LDA #$16                    ; B910
    STA SpawnFrameBank          ; B912
    LDA #$62                    ; B915
    STA SpawnSpriteAttr         ; B917
    LDA #$00                    ; B91A
    STA SpawnByte15             ; B91C
    LDA #$02                    ; B91F
    STA $04                     ; B921
    LDA #$0C                    ; B923
    STA $05                     ; B925
    JSR EmptyRoutine            ; B927
    JSR SpawnObjectSlots1to13   ; B92A
    RTS                         ; B92D
ShowGameOver:
; $05AE = 3, $05AD = 5 (State43 then waits $40 frames), ClearAllObjects, queues a 16 x 3 block from screen offset $0CC0 at PPU $0416
    LDA #$03                    ; B92E
    STA PlayPhase               ; B930
    LDA #$05                    ; B933
    STA SwapBusy                ; B935
    LDA #$00                    ; B938
    STA MatchFrame              ; B93A
    STA TitleChoice             ; B93D
    JSR ClearAllObjects         ; B940
    LDA #$0C                    ; B943
    STA $05                     ; B945
    LDA #$C0                    ; B947
    STA $04                     ; B949
    LDA #$16                    ; B94B
    STA $02                     ; B94D
    LDA #$04                    ; B94F
    STA $03                     ; B951
    LDA #$10                    ; B953
    STA $06                     ; B955
    LDA #$03                    ; B957
    STA $07                     ; B959
    JSR QueueScreenBlockX2      ; B95B
    JSR WaitFrameRunObjects     ; B95E
    RTS                         ; B961
InitRecordTable:
; copies 24 bytes (eight 3-byte records) from $B973 to $0654
    LDY #$00                    ; B962
B0FC_B964:
    LDA B0FC_B973,Y             ; B964
    STA RecordTable,Y           ; B967
    INY                         ; B96A
    CPY #$18                    ; B96B
    BCS B0FC_B972               ; B96D
    JMP B0FC_B964               ; B96F
B0FC_B972:
    RTS                         ; B972
B0FC_B973:
    .byte $13,$88,$08,$0F,$A0,$07,$0B,$B8,$06,$09,$C4,$05,$07,$D0,$04,$05
    .byte $DC,$03,$03,$E8,$02,$01,$F4,$01
B0FC_B98B:
    RTS                         ; B98B
EnterScoreInRecordTable:
; total $05AF/$05B0 and count $05A5 overwrite the first of the eight records at $0654 that is lower (the records below are not moved down)
    LDY #$00                    ; B98C
B0FC_B98E:
    LDA RecordTable,Y           ; B98E
    CMP TotalPoints             ; B991
    BCS B0FC_B9A9               ; B994
    LDA TotalPoints             ; B996
    STA RecordTable,Y           ; B999
    LDA TotalPoints+1           ; B99C
    STA RecordTable+1,Y         ; B99F
    LDA MatchedMoves            ; B9A2
    STA RecordTable+2,Y         ; B9A5
    RTS                         ; B9A8
B0FC_B9A9:
    CMP TotalPoints             ; B9A9
    BEQ B0FC_B9B8               ; B9AC
    INY                         ; B9AE
    INY                         ; B9AF
    INY                         ; B9B0
    CPY #$18                    ; B9B1
    BCS B0FC_B98B               ; B9B3
    JMP B0FC_B98E               ; B9B5
B0FC_B9B8:
    LDA RecordTable+1,Y         ; B9B8
    CMP TotalPoints+1           ; B9BB
    BCS B0FC_B9D3               ; B9BE
    LDA TotalPoints             ; B9C0
    STA RecordTable,Y           ; B9C3
    LDA TotalPoints+1           ; B9C6
    STA RecordTable+1,Y         ; B9C9
    LDA MatchedMoves            ; B9CC
    STA RecordTable+2,Y         ; B9CF
    RTS                         ; B9D2
B0FC_B9D3:
    INY                         ; B9D3
    INY                         ; B9D4
    INY                         ; B9D5
    CPY #$18                    ; B9D6
    BCS B0FC_B98B               ; B9D8
    JMP B0FC_B98E               ; B9DA
DrawRecordTable:
; eight rows: each record's 16-bit value as five digits (TakeDecimalDigit) and its third byte as two digits (SplitTensDigit)
    LDA #$00                    ; B9DD
    STA RecordOffset            ; B9DF
    STA RecordRow               ; B9E2
B0FC_B9E5:
    LDY RecordOffset            ; B9E5
    LDA RecordTable,Y           ; B9E8
    STA DecValue                ; B9EB
    LDA RecordTable+1,Y         ; B9EE
    STA DecValue+1              ; B9F1
    LDA #$10                    ; B9F4
    STA DecDivisor+1            ; B9F6
    LDA #$27                    ; B9F9
    STA DecDivisor              ; B9FB
    JSR TakeDecimalDigit        ; B9FE
    LDA $00                     ; BA01
    ASL A                       ; BA03
    TAY                         ; BA04
    LDA B0FC_BC8F,Y             ; BA05
    STA PacedBlockSrc           ; BA08
    LDA B0FC_BC90,Y             ; BA0B
    STA PacedBlockSrc+1         ; BA0E
    LDA RecordRow               ; BA11
    ASL A                       ; BA14
    TAY                         ; BA15
    LDA B0FC_BCA3,Y             ; BA16
    STA PacedBlockPpu           ; BA19
    LDA B0FC_BCA4,Y             ; BA1C
    STA PacedBlockPpu+1         ; BA1F
    LDA #$01                    ; BA22
    STA PacedBlockWidth         ; BA24
    STA PacedBlockHeight        ; BA27
    JSR QueueBlockPaced         ; BA2A
    LDA #$E8                    ; BA2D
    STA DecDivisor+1            ; BA2F
    LDA #$03                    ; BA32
    STA DecDivisor              ; BA34
    JSR TakeDecimalDigit        ; BA37
    LDA $00                     ; BA3A
    ASL A                       ; BA3C
    TAY                         ; BA3D
    LDA B0FC_BC8F,Y             ; BA3E
    STA PacedBlockSrc           ; BA41
    LDA B0FC_BC90,Y             ; BA44
    STA PacedBlockSrc+1         ; BA47
    LDA PacedBlockPpu           ; BA4A
    CLC                         ; BA4D
    ADC #$02                    ; BA4E
    STA PacedBlockPpu           ; BA50
    JSR QueueBlockPaced         ; BA53
    LDA #$64                    ; BA56
    STA DecDivisor+1            ; BA58
    LDA #$00                    ; BA5B
    STA DecDivisor              ; BA5D
    JSR TakeDecimalDigit        ; BA60
    LDA $00                     ; BA63
    ASL A                       ; BA65
    TAY                         ; BA66
    LDA B0FC_BC8F,Y             ; BA67
    STA PacedBlockSrc           ; BA6A
    LDA B0FC_BC90,Y             ; BA6D
    STA PacedBlockSrc+1         ; BA70
    LDA PacedBlockPpu           ; BA73
    CLC                         ; BA76
    ADC #$02                    ; BA77
    STA PacedBlockPpu           ; BA79
    JSR QueueBlockPaced         ; BA7C
    LDA #$0A                    ; BA7F
    STA DecDivisor+1            ; BA81
    LDA #$00                    ; BA84
    STA DecDivisor              ; BA86
    JSR TakeDecimalDigit        ; BA89
    LDA $00                     ; BA8C
    ASL A                       ; BA8E
    TAY                         ; BA8F
    LDA B0FC_BC8F,Y             ; BA90
    STA PacedBlockSrc           ; BA93
    LDA B0FC_BC90,Y             ; BA96
    STA PacedBlockSrc+1         ; BA99
    LDA PacedBlockPpu           ; BA9C
    CLC                         ; BA9F
    ADC #$02                    ; BAA0
    STA PacedBlockPpu           ; BAA2
    JSR QueueBlockPaced         ; BAA5
    LDA DecValue+1              ; BAA8
    ASL A                       ; BAAB
    TAY                         ; BAAC
    LDA B0FC_BC8F,Y             ; BAAD
    STA PacedBlockSrc           ; BAB0
    LDA B0FC_BC90,Y             ; BAB3
    STA PacedBlockSrc+1         ; BAB6
    LDA PacedBlockPpu           ; BAB9
    CLC                         ; BABC
    ADC #$02                    ; BABD
    STA PacedBlockPpu           ; BABF
    JSR QueueBlockPaced         ; BAC2
    LDY RecordOffset            ; BAC5
    LDA RecordTable+2,Y         ; BAC8
    STA DigitOnes               ; BACB
    LDA #$00                    ; BACE
    STA DigitTens               ; BAD0
    JSR SplitTensDigit          ; BAD3
    LDA DigitTens               ; BAD6
    ASL A                       ; BAD9
    TAY                         ; BADA
    LDA B0FC_BC8F,Y             ; BADB
    STA PacedBlockSrc           ; BADE
    LDA B0FC_BC90,Y             ; BAE1
    STA PacedBlockSrc+1         ; BAE4
    LDA RecordRow               ; BAE7
    ASL A                       ; BAEA
    TAY                         ; BAEB
    LDA B0FC_BCC3,Y             ; BAEC
    STA PacedBlockPpu           ; BAEF
    LDA B0FC_BCC4,Y             ; BAF2
    STA PacedBlockPpu+1         ; BAF5
    LDA #$01                    ; BAF8
    STA PacedBlockWidth         ; BAFA
    STA PacedBlockHeight        ; BAFD
    JSR QueueBlockPaced         ; BB00
    LDA DigitOnes               ; BB03
    ASL A                       ; BB06
    TAY                         ; BB07
    LDA B0FC_BC8F,Y             ; BB08
    STA PacedBlockSrc           ; BB0B
    LDA B0FC_BC90,Y             ; BB0E
    STA PacedBlockSrc+1         ; BB11
    LDA RecordRow               ; BB14
    ASL A                       ; BB17
    TAY                         ; BB18
    LDA B0FC_BCB3,Y             ; BB19
    STA PacedBlockPpu           ; BB1C
    LDA B0FC_BCB4,Y             ; BB1F
    STA PacedBlockPpu+1         ; BB22
    LDA #$01                    ; BB25
    STA PacedBlockWidth         ; BB27
    STA PacedBlockHeight        ; BB2A
    JSR QueueBlockPaced         ; BB2D
    LDA RecordOffset            ; BB30
    CLC                         ; BB33
    ADC #$03                    ; BB34
    STA RecordOffset            ; BB36
    INC RecordRow               ; BB39
    LDA RecordRow               ; BB3C
    CMP #$08                    ; BB3F
    BCS B0FC_BB46               ; BB41
    JMP B0FC_B9E5               ; BB43
B0FC_BB46:
    RTS                         ; BB46
DrawResultValue:
; the 16-bit value $05AF:$05B0 as five digits from PPU $0666
    LDA TotalPoints+1           ; BB47
    STA DecValue+1              ; BB4A
    LDA TotalPoints             ; BB4D
    STA DecValue                ; BB50
    LDA #$10                    ; BB53
    STA DecDivisor+1            ; BB55
    LDA #$27                    ; BB58
    STA DecDivisor              ; BB5A
    JSR TakeDecimalDigit        ; BB5D
    LDA $00                     ; BB60
    ASL A                       ; BB62
    TAY                         ; BB63
    LDA B0FC_BC7B,Y             ; BB64
    STA PacedBlockSrc           ; BB67
    LDA B0FC_BC7C,Y             ; BB6A
    STA PacedBlockSrc+1         ; BB6D
    LDA #$66                    ; BB70
    STA PacedBlockPpu           ; BB72
    LDA #$06                    ; BB75
    STA PacedBlockPpu+1         ; BB77
    LDA #$01                    ; BB7A
    STA PacedBlockWidth         ; BB7C
    STA PacedBlockHeight        ; BB7F
    JSR QueueBlockPaced         ; BB82
    LDA #$E8                    ; BB85
    STA DecDivisor+1            ; BB87
    LDA #$03                    ; BB8A
    STA DecDivisor              ; BB8C
    JSR TakeDecimalDigit        ; BB8F
    LDA $00                     ; BB92
    ASL A                       ; BB94
    TAY                         ; BB95
    LDA B0FC_BC7B,Y             ; BB96
    STA PacedBlockSrc           ; BB99
    LDA B0FC_BC7C,Y             ; BB9C
    STA PacedBlockSrc+1         ; BB9F
    LDA PacedBlockPpu           ; BBA2
    CLC                         ; BBA5
    ADC #$02                    ; BBA6
    STA PacedBlockPpu           ; BBA8
    JSR QueueBlockPaced         ; BBAB
    LDA #$64                    ; BBAE
    STA DecDivisor+1            ; BBB0
    LDA #$00                    ; BBB3
    STA DecDivisor              ; BBB5
    JSR TakeDecimalDigit        ; BBB8
    LDA $00                     ; BBBB
    ASL A                       ; BBBD
    TAY                         ; BBBE
    LDA B0FC_BC7B,Y             ; BBBF
    STA PacedBlockSrc           ; BBC2
    LDA B0FC_BC7C,Y             ; BBC5
    STA PacedBlockSrc+1         ; BBC8
    LDA PacedBlockPpu           ; BBCB
    CLC                         ; BBCE
    ADC #$02                    ; BBCF
    STA PacedBlockPpu           ; BBD1
    JSR QueueBlockPaced         ; BBD4
    LDA #$0A                    ; BBD7
    STA DecDivisor+1            ; BBD9
    LDA #$00                    ; BBDC
    STA DecDivisor              ; BBDE
    JSR TakeDecimalDigit        ; BBE1
    LDA $00                     ; BBE4
    ASL A                       ; BBE6
    TAY                         ; BBE7
    LDA B0FC_BC7B,Y             ; BBE8
    STA PacedBlockSrc           ; BBEB
    LDA B0FC_BC7C,Y             ; BBEE
    STA PacedBlockSrc+1         ; BBF1
    LDA PacedBlockPpu           ; BBF4
    CLC                         ; BBF7
    ADC #$02                    ; BBF8
    STA PacedBlockPpu           ; BBFA
    JSR QueueBlockPaced         ; BBFD
    LDA DecValue+1              ; BC00
    ASL A                       ; BC03
    TAY                         ; BC04
    LDA B0FC_BC7B,Y             ; BC05
    STA PacedBlockSrc           ; BC08
    LDA B0FC_BC7C,Y             ; BC0B
    STA PacedBlockSrc+1         ; BC0E
    LDA PacedBlockPpu           ; BC11
    CLC                         ; BC14
    ADC #$02                    ; BC15
    STA PacedBlockPpu           ; BC17
    JSR QueueBlockPaced         ; BC1A
    RTS                         ; BC1D
TakeDecimalDigit:
; Divide32by16 of $05B3:$05B4 by $05B5:$05B6; quotient digit in $00, remainder back in $05B3:$05B4
    LDA DecValue+1              ; BC1E
    STA $00                     ; BC21
    LDA DecValue                ; BC23
    STA $01                     ; BC26
    LDA #$00                    ; BC28
    STA $02                     ; BC2A
    STA $03                     ; BC2C
    LDA DecDivisor+1            ; BC2E
    STA $04                     ; BC31
    LDA DecDivisor              ; BC33
    STA $05                     ; BC36
    JSR Divide32by16            ; BC38
    LDA $06                     ; BC3B
    STA DecValue+1              ; BC3D
    LDA $07                     ; BC40
    STA DecValue                ; BC42
    RTS                         ; BC45
QueueBlockPaced:
; QueueScreenBlockX2 from ($05B7) to PPU ($05B9), size $05BC x $05BD; every fifth call WaitFrameRunObjects
    LDA PacedBlockSrc           ; BC46
    STA $04                     ; BC49
    LDA PacedBlockSrc+1         ; BC4B
    STA $05                     ; BC4E
    LDA PacedBlockPpu           ; BC50
    STA $02                     ; BC53
    LDA PacedBlockPpu+1         ; BC55
    STA $03                     ; BC58
    LDA PacedBlockWidth         ; BC5A
    STA $06                     ; BC5D
    LDA PacedBlockHeight        ; BC5F
    STA $07                     ; BC62
    JSR QueueScreenBlockX2      ; BC64
    INC PacedCount              ; BC67
    LDA PacedCount              ; BC6A
    CMP #$05                    ; BC6D
    BCS B0FC_BC72               ; BC6F
    RTS                         ; BC71
B0FC_BC72:
    JSR WaitFrameRunObjects     ; BC72
    LDA #$00                    ; BC75
    STA PacedCount              ; BC77
    RTS                         ; BC7A
B0FC_BC7B:
    .byte $00
B0FC_BC7C:
    .byte $08
; data region $1F9C7D-$1F9C82 (table): bank 0FC: entries for digits 1-3 of the digit tile table $BC7B (10 words, digits 0-9, up to the table $BC8F), read with the decimal digit from TakeDecimalDigit * 2 at $BB64 and four other places
    .byte $02,$08,$04,$08,$06,$08,$08,$08,$0A,$08,$0C,$08,$0E,$08,$10,$08
    .byte $12,$08
B0FC_BC8F:
    .byte $40
B0FC_BC90:
    .byte $08,$42,$08,$44,$08,$46,$08,$48,$08,$4A,$08,$4C,$08,$4E,$08,$50
    .byte $08
; data region $1F9CA1-$1F9CA2 (table): bank 0FC: entry for digit 9 of the digit tile table $BC8F (10 words up to the table $BCA3), read with the decimal digit from TakeDecimalDigit * 2 at $BA05 and six other places
    .byte $52,$08
B0FC_BCA3:
    .byte $58
B0FC_BCA4:
    .byte $02,$D8,$02,$58,$03,$D8,$03,$58,$04,$D8,$04,$58,$05,$D8,$05
B0FC_BCB3:
    .byte $6C
B0FC_BCB4:
    .byte $02,$EC,$02,$6C,$03,$EC,$03,$6C,$04,$EC,$04,$6C,$05,$EC,$05
B0FC_BCC3:
    .byte $6A
B0FC_BCC4:
    .byte $02,$EA,$02,$6A,$03,$EA,$03,$6A,$04,$EA,$04,$6A,$05,$EA,$05,$00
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
