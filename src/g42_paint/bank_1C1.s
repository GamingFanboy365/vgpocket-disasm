; Paint -- bank $1C1, file $382000-$383FFF, CPU $A000-$BFFF
; code 7411 bytes, CPU data 517, graphics 0, untouched 382
.segment "BANK_1C1"

; data region $382000-$382000 (unused): bank 1C1 $A000: bank ID byte ($02, the bank's offset in the module in 4 KB units, see $380000); nothing reads it
    .byte $02
B1C1_A001:
    .addr B1C1_A019             ; A001
    .addr B1C1_A25F             ; A003
    .addr B1C1_A475             ; A005
    .addr B1C1_A68B             ; A007
    .addr B1C1_A70D             ; A009
    .addr B1C1_A78F             ; A00B
    .addr B1C1_A8DB             ; A00D
    .addr B1C1_A90D             ; A00F
    .addr B1C1_A955             ; A011
    .addr B1C1_A99D             ; A013
    .addr B1C1_A9E5             ; A015
    .addr B1C1_AA2D             ; A017
B1C1_A019:
    .addr B1C1_A01B             ; A019
B1C1_A01B:
    .addr B1C1_A01D             ; A01B
B1C1_A01D:
    .addr B1C1_A01F             ; A01D
B1C1_A01F:
    .addr B1C1_A033             ; A01F
    .byte $10,$02,$00,$00,$00,$00
B1C1_A027:
    .byte $00,$01
B1C1_A029:
    .byte $02,$03
B1C1_A02B:
    .byte $04,$05
B1C1_A02D:
    .byte $06,$07
B1C1_A02F:
    JSR StopObjectMotion        ; A02F
    RTS                         ; A032
B1C1_A033:
    LDA MoverWaitTimer          ; A033
    BNE B1C1_A02F               ; A036
    JSR CheckPlayerContacts     ; A038
    LDA PlayerRow               ; A03B
    STA PlayerTestRow           ; A03E
    LDA PlayerCol               ; A041
    STA PlayerTestCol           ; A044
    LDA PushState               ; A047
    CMP #$01                    ; A04A
    BNE B1C1_A05B               ; A04C
    LDA PlayerStepCount         ; A04E
    CMP #$03                    ; A051
    BCS B1C1_A058               ; A053
    JMP ContinuePlayerMove      ; A055
B1C1_A058:
    JMP DispatchPlayerDirection ; A058
B1C1_A05B:
    LDA PlayerStepCount         ; A05B
    CMP #$07                    ; A05E
    BCS B1C1_A065               ; A060
    JMP ContinuePlayerMove      ; A062
B1C1_A065:
    JSR ApplyPushStep           ; A065
    LDA PushDir                 ; A068
    BEQ B1C1_A070               ; A06B
    JMP DispatchPlayerDirection ; A06D
B1C1_A070:
    LDA #$01                    ; A070
    STA PlayerStepFlag          ; A072
    JSR CheckMazePainted        ; A075
    LDA PadHeld                 ; A078
    AND #$08                    ; A07A
    BEQ B1C1_A0FA               ; A07C
TryPlayerMoveUp:
; the two maze cells above the player (CheckPlayerCell at $0583/$0584); both open: StepPlayerUp and SetPlayerVelocityUp; else direction $0588 cleared, position kept, StopObjectY
    DEC PlayerTestRow           ; A07E
    DEC PlayerTestRow           ; A081
    JSR CheckPlayerCell         ; A084
    LDA CellValue               ; A087
    BEQ B1C1_A0DC               ; A08A
    LDA PlayerRow               ; A08C
    SEC                         ; A08F
    SBC #$02                    ; A090
    STA PlayerTestRow           ; A092
    DEC PlayerTestCol           ; A095
    JSR CheckPlayerCell         ; A098
    LDA CellValue               ; A09B
    BEQ B1C1_A0DC               ; A09E
    JSR StepPlayerUp            ; A0A0
SetPlayerVelocityUp:
; animation pointer $A027 in $0A00/$0A10,X, StopObjectX, Y speed -1 ($0920/$0930), -2 while pushed up ($05CC, $059B = 8)
    LDA #<B1C1_A027             ; A0A3
    STA ObjAnimListLo,X         ; A0A5
    LDA #>B1C1_A027             ; A0A8
    STA ObjAnimListHi,X         ; A0AA
    JSR StopObjectX             ; A0AD
    LDA PushState               ; A0B0
    BEQ B1C1_A0CC               ; A0B3
    LDA PushDir                 ; A0B5
    CMP #$08                    ; A0B8
    BNE B1C1_A0CC               ; A0BA
    LDA #$00                    ; A0BC
    STA ObjSpeedYFrac,X         ; A0BE
    LDA #$FE                    ; A0C1
    STA ObjSpeedYLo,X           ; A0C3
    LDA #$FF                    ; A0C6
    STA ObjSpeedYHi,X           ; A0C8
    RTS                         ; A0CB
B1C1_A0CC:
    LDA #$00                    ; A0CC
    STA ObjSpeedYFrac,X         ; A0CE
    LDA #$FF                    ; A0D1
    STA ObjSpeedYLo,X           ; A0D3
    LDA #$FF                    ; A0D6
    STA ObjSpeedYHi,X           ; A0D8
    RTS                         ; A0DB
B1C1_A0DC:
    LDA PlayerDir               ; A0DC
    CMP #$08                    ; A0DF
    BNE B1C1_A0E8               ; A0E1
    LDA #$00                    ; A0E3
    STA PlayerDir               ; A0E5
B1C1_A0E8:
    LDA PlayerCol               ; A0E8
    STA PlayerTestCol           ; A0EB
    LDA PlayerRow               ; A0EE
    STA PlayerTestRow           ; A0F1
    JSR StopObjectY             ; A0F4
    JMP B1C1_A25B               ; A0F7
B1C1_A0FA:
    LDA PadHeld                 ; A0FA
    AND #$04                    ; A0FC
    BEQ B1C1_A174               ; A0FE
TryPlayerMoveDown:
; as TryPlayerMoveUp for the cells below, StepPlayerDown
    INC PlayerTestRow           ; A100
    JSR CheckPlayerCell         ; A103
    LDA CellValue               ; A106
    BEQ B1C1_A156               ; A109
    LDA PlayerRow               ; A10B
    STA PlayerTestRow           ; A10E
    INC PlayerTestRow           ; A111
    DEC PlayerTestCol           ; A114
    JSR CheckPlayerCell         ; A117
    LDA CellValue               ; A11A
    BEQ B1C1_A156               ; A11D
    JSR StepPlayerDown          ; A11F
SetPlayerVelocityDown:
; animation $A029, StopObjectX, Y speed +1 (+2 while pushed down)
    LDA #<B1C1_A029             ; A122
    STA ObjAnimListLo,X         ; A124
    LDA #>B1C1_A029             ; A127
    STA ObjAnimListHi,X         ; A129
    JSR StopObjectX             ; A12C
    LDA PushState               ; A12F
    BEQ B1C1_A146               ; A132
    LDA PushDir                 ; A134
    CMP #$04                    ; A137
    BNE B1C1_A146               ; A139
    LDA #$02                    ; A13B
    STA ObjSpeedYLo,X           ; A13D
    LDA #$00                    ; A140
    STA ObjSpeedYHi,X           ; A142
    RTS                         ; A145
B1C1_A146:
    LDA #$00                    ; A146
    STA ObjSpeedYFrac,X         ; A148
    LDA #$01                    ; A14B
    STA ObjSpeedYLo,X           ; A14D
    LDA #$00                    ; A150
    STA ObjSpeedYHi,X           ; A152
    RTS                         ; A155
B1C1_A156:
    LDA PlayerDir               ; A156
    CMP #$04                    ; A159
    BNE B1C1_A0E8               ; A15B
    LDA #$00                    ; A15D
    STA PlayerDir               ; A15F
    LDA PlayerCol               ; A162
    STA PlayerTestCol           ; A165
    LDA PlayerRow               ; A168
    STA PlayerTestRow           ; A16B
    JSR StopObjectY             ; A16E
    JMP B1C1_A25B               ; A171
B1C1_A174:
    LDA PadHeld                 ; A174
    AND #$02                    ; A176
    BEQ B1C1_A1E9               ; A178
TryPlayerMoveLeft:
; as TryPlayerMoveUp for the cells to the left, StepPlayerLeft
    DEC PlayerTestCol           ; A17A
    DEC PlayerTestCol           ; A17D
    JSR CheckPlayerCell         ; A180
    LDA CellValue               ; A183
    BEQ B1C1_A1CB               ; A186
    LDA PlayerRow               ; A188
    STA PlayerTestRow           ; A18B
    DEC PlayerTestRow           ; A18E
    JSR CheckPlayerCell         ; A191
    LDA CellValue               ; A194
    BEQ B1C1_A1CB               ; A197
    JSR StepPlayerLeft          ; A199
SetPlayerVelocityLeft:
; animation $A02B, StopObjectY, X speed -1 ($0950/$0960), -2 while pushed left
    LDA #<B1C1_A02B             ; A19C
    STA ObjAnimListLo,X         ; A19E
    LDA #>B1C1_A02B             ; A1A1
    STA ObjAnimListHi,X         ; A1A3
    JSR StopObjectY             ; A1A6
    LDA PushState               ; A1A9
    BEQ B1C1_A1C0               ; A1AC
    LDA PushDir                 ; A1AE
    CMP #$02                    ; A1B1
    BNE B1C1_A1C0               ; A1B3
    LDA #$FE                    ; A1B5
    STA ObjSpeedXLo,X           ; A1B7
    LDA #$FF                    ; A1BA
    STA ObjSpeedXHi,X           ; A1BC
    RTS                         ; A1BF
B1C1_A1C0:
    LDA #$FF                    ; A1C0
    STA ObjSpeedXLo,X           ; A1C2
    LDA #$FF                    ; A1C5
    STA ObjSpeedXHi,X           ; A1C7
    RTS                         ; A1CA
B1C1_A1CB:
    LDA PlayerDir               ; A1CB
    CMP #$02                    ; A1CE
    BNE B1C1_A1D7               ; A1D0
    LDA #$00                    ; A1D2
    STA PlayerDir               ; A1D4
B1C1_A1D7:
    LDA PlayerCol               ; A1D7
    STA PlayerTestCol           ; A1DA
    LDA PlayerRow               ; A1DD
    STA PlayerTestRow           ; A1E0
    JSR StopObjectX             ; A1E3
    JMP B1C1_A25B               ; A1E6
B1C1_A1E9:
    LDA PadHeld                 ; A1E9
    AND #$01                    ; A1EB
    BEQ B1C1_A25B               ; A1ED
TryPlayerMoveRight:
; as TryPlayerMoveUp for the cells to the right, StepPlayerRight
    INC PlayerTestCol           ; A1EF
    JSR CheckPlayerCell         ; A1F2
    LDA CellValue               ; A1F5
    BEQ B1C1_A23D               ; A1F8
    LDA PlayerRow               ; A1FA
    STA PlayerTestRow           ; A1FD
    DEC PlayerTestRow           ; A200
    JSR CheckPlayerCell         ; A203
    LDA CellValue               ; A206
    BEQ B1C1_A23D               ; A209
    JSR StepPlayerRight         ; A20B
SetPlayerVelocityRight:
; animation $A02D, StopObjectY, X speed +1 (+2 while pushed right)
    LDA #<B1C1_A02D             ; A20E
    STA ObjAnimListLo,X         ; A210
    LDA #>B1C1_A02D             ; A213
    STA ObjAnimListHi,X         ; A215
    JSR StopObjectY             ; A218
    LDA PushState               ; A21B
    BEQ B1C1_A232               ; A21E
    LDA PushDir                 ; A220
    CMP #$01                    ; A223
    BNE B1C1_A232               ; A225
    LDA #$02                    ; A227
    STA ObjSpeedXLo,X           ; A229
    LDA #$00                    ; A22C
    STA ObjSpeedXHi,X           ; A22E
    RTS                         ; A231
B1C1_A232:
    LDA #$01                    ; A232
    STA ObjSpeedXLo,X           ; A234
    LDA #$00                    ; A237
    STA ObjSpeedXHi,X           ; A239
    RTS                         ; A23C
B1C1_A23D:
    LDA PlayerDir               ; A23D
    CMP #$01                    ; A240
    BNE B1C1_A249               ; A242
    LDA #$00                    ; A244
    STA PlayerDir               ; A246
B1C1_A249:
    LDA PlayerCol               ; A249
    STA PlayerTestCol           ; A24C
    LDA PlayerRow               ; A24F
    STA PlayerTestRow           ; A252
    JSR StopObjectX             ; A255
    JMP B1C1_A25B               ; A258
B1C1_A25B:
    JSR DispatchPlayerDirection ; A25B
    RTS                         ; A25E
B1C1_A25F:
; data region $38225F-$38225F (table): bank 1C1 $A25F: the low byte of the first word ($A261, animation-set group 0) of object type 1's table, which the type table word at $A003 points to. EVTCVTFun reads it by LDA ($02),Y at $E8A8 with Y = 0 and the high byte $A260 by LDA ($02),Y at $E8AD with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A260 only as the second byte of this word); recordings read $A260, so the load before it read $A25F. Its own read flag is also the dummy read after the RTS at $A25E
    .addr B1C1_A261             ; A25F
B1C1_A261:
    .addr B1C1_A263             ; A261
B1C1_A263:
    .addr B1C1_A269             ; A263
    .addr B1C1_A29F             ; A265
; data region $382267-$382268 (table): bank 1C1: object action table at $A263 (type 1): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1C1_A441             ; A267
B1C1_A269:
    .addr B1C1_A273             ; A269
    .byte $10,$02,$00,$00,$00,$00,$08,$09
B1C1_A273:
    LDA TimerSteps              ; A273
    CMP #$05                    ; A276
    BCC B1C1_A29E               ; A278
    LDA #$00                    ; A27A
    STA ObjSpeedYFrac,X         ; A27C
    LDA #$FE                    ; A27F
    STA ObjSpeedYLo,X           ; A281
    LDA #$FF                    ; A284
    STA ObjSpeedYHi,X           ; A286
    LDA EVTYPosiL,X             ; A289
    CMP #$50                    ; A28C
    BNE B1C1_A29E               ; A28E
    LDA Enemy1Row               ; A290
    SEC                         ; A293
    SBC #$03                    ; A294
    STA Enemy1Row               ; A296
    LDA #$01                    ; A299
    JSR SetObjectAction         ; A29B
B1C1_A29E:
    RTS                         ; A29E
B1C1_A29F:
; data region $38229F-$38229F (table): bank 1C1 $A29F: the low byte of the handler address ($A2B3) that starts the record of object type 1, action 1 (action table word at $A265). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E8DA, $E8E0, $E8E6 and $E8EC with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A2A0-$A2A2), which that code reaches only after loading byte 0 through the same pointer, so $A29F was read. Its own read flag is also the dummy read after the RTS at $A29E
    .addr B1C1_A2B3             ; A29F
    .byte $10,$02,$00,$00,$00,$00
B1C1_A2A7:
    .byte $08,$09
B1C1_A2A9:
    .byte $0A,$0B
B1C1_A2AB:
    .byte $0C,$0D
B1C1_A2AD:
    .byte $0E,$0F
B1C1_A2AF:
    JSR StopObjectMotion        ; A2AF
    RTS                         ; A2B2
B1C1_A2B3:
    LDA MoverWaitTimer          ; A2B3
    BNE B1C1_A2AF               ; A2B6
    LDA Enemy1Row               ; A2B8
    STA Enemy1TestRow           ; A2BB
    LDA Enemy1Col               ; A2BE
    STA Enemy1TestCol           ; A2C1
    LDA Enemy1StepCount         ; A2C4
    CMP #$07                    ; A2C7
    BCS B1C1_A2CE               ; A2C9
    JMP ContinueEnemy1Move      ; A2CB
B1C1_A2CE:
    LDA PushDir                 ; A2CE
    BEQ B1C1_A31E               ; A2D1
    LDA Enemy1Row               ; A2D3
    CMP PlayerRow               ; A2D6
    BCS B1C1_A2E9               ; A2D9
    LDA PlayerRow               ; A2DB
    SEC                         ; A2DE
    SBC Enemy1Row               ; A2DF
    CMP #$02                    ; A2E2
    BCS B1C1_A31E               ; A2E4
    JMP B1C1_A2F4               ; A2E6
B1C1_A2E9:
    LDA Enemy1Row               ; A2E9
    SEC                         ; A2EC
    SBC PlayerRow               ; A2ED
    CMP #$02                    ; A2F0
    BCS B1C1_A31E               ; A2F2
B1C1_A2F4:
    LDA Enemy1Col               ; A2F4
    CMP PlayerCol               ; A2F7
    BCS B1C1_A30A               ; A2FA
    LDA PlayerCol               ; A2FC
    SEC                         ; A2FF
    SBC Enemy1Col               ; A300
    CMP #$02                    ; A303
    BCS B1C1_A31E               ; A305
    JMP B1C1_A315               ; A307
B1C1_A30A:
    LDA Enemy1Col               ; A30A
    SEC                         ; A30D
    SBC PlayerCol               ; A30E
    CMP #$02                    ; A311
    BCS B1C1_A31E               ; A313
B1C1_A315:
    JSR AwardCatchBonus         ; A315
    LDA #$02                    ; A318
    JSR SetObjectAction         ; A31A
    RTS                         ; A31D
B1C1_A31E:
    JSR ListEnemy1Directions    ; A31E
    LDA #$00                    ; A321
    STA Enemy1DirIndex          ; A323
B1C1_A326:
    JMP TryNextEnemy1Direction  ; A326
TryEnemy1MoveUp:
; the two cells above enemy 1 ($0590/$0591) with ReadEnemy1TestCell; both open: StepEnemy1Up and SetEnemy1VelocityUp; a blocked cell goes to TryNextEnemy1Direction
    LDA Enemy1Row               ; A329
    SEC                         ; A32C
    SBC #$02                    ; A32D
    STA Enemy1TestRow           ; A32F
    JSR ReadEnemy1TestCell      ; A332
    LDA CellValue               ; A335
    BEQ B1C1_A326               ; A338
    LDA Enemy1Row               ; A33A
    SEC                         ; A33D
    SBC #$02                    ; A33E
    STA Enemy1TestRow           ; A340
    DEC Enemy1TestCol           ; A343
    JSR ReadEnemy1TestCell      ; A346
    LDA CellValue               ; A349
    BEQ B1C1_A326               ; A34C
    JSR StepEnemy1Up            ; A34E
SetEnemy1VelocityUp:
; animation $A2A7, StopObjectX, Y speed -1
    LDA #<B1C1_A2A7             ; A351
    STA ObjAnimListLo,X         ; A353
    LDA #>B1C1_A2A7             ; A356
    STA ObjAnimListHi,X         ; A358
    JSR StopObjectX             ; A35B
    LDA #$00                    ; A35E
    STA ObjSpeedYFrac,X         ; A360
    LDA #$FF                    ; A363
    STA ObjSpeedYLo,X           ; A365
    LDA #$FF                    ; A368
    STA ObjSpeedYHi,X           ; A36A
    RTS                         ; A36D
TryEnemy1MoveDown:
; as TryEnemy1MoveUp for the cells below, StepEnemy1Down
    LDA Enemy1Row               ; A36E
    STA Enemy1TestRow           ; A371
    LDA Enemy1Col               ; A374
    STA Enemy1TestCol           ; A377
    INC Enemy1TestRow           ; A37A
    JSR ReadEnemy1TestCell      ; A37D
    LDA CellValue               ; A380
    BEQ B1C1_A326               ; A383
    LDA Enemy1Row               ; A385
    STA Enemy1TestRow           ; A388
    INC Enemy1TestRow           ; A38B
    DEC Enemy1TestCol           ; A38E
    JSR ReadEnemy1TestCell      ; A391
    LDA CellValue               ; A394
    BEQ B1C1_A326               ; A397
    JSR StepEnemy1Down          ; A399
SetEnemy1VelocityDown:
; animation $A2A9, StopObjectX, Y speed +1 ($0910 is not cleared here)
    LDA #<B1C1_A2A9             ; A39C
    STA ObjAnimListLo,X         ; A39E
    LDA #>B1C1_A2A9             ; A3A1
    STA ObjAnimListHi,X         ; A3A3
    JSR StopObjectX             ; A3A6
    LDA #$01                    ; A3A9
    STA ObjSpeedYLo,X           ; A3AB
    LDA #$00                    ; A3AE
    STA ObjSpeedYHi,X           ; A3B0
    RTS                         ; A3B3
TryEnemy1MoveLeft:
; as TryEnemy1MoveUp for the cells to the left, StepEnemy1Left
    LDA Enemy1Row               ; A3B4
    STA Enemy1TestRow           ; A3B7
    LDA Enemy1Col               ; A3BA
    SEC                         ; A3BD
    SBC #$02                    ; A3BE
    STA Enemy1TestCol           ; A3C0
    JSR ReadEnemy1TestCell      ; A3C3
    LDA CellValue               ; A3C6
    BEQ B1C1_A3F7               ; A3C9
    LDA Enemy1Row               ; A3CB
    STA Enemy1TestRow           ; A3CE
    DEC Enemy1TestRow           ; A3D1
    JSR ReadEnemy1TestCell      ; A3D4
    LDA CellValue               ; A3D7
    BEQ B1C1_A3F7               ; A3DA
    JSR StepEnemy1Left          ; A3DC
SetEnemy1VelocityLeft:
; animation pointer, StopObjectY, X speed -1
    LDA #<B1C1_A2AB             ; A3DF
    STA ObjAnimListLo,X         ; A3E1
    LDA #>B1C1_A2AB             ; A3E4
    STA ObjAnimListHi,X         ; A3E6
    JSR StopObjectY             ; A3E9
    LDA #$FF                    ; A3EC
    STA ObjSpeedXLo,X           ; A3EE
    LDA #$FF                    ; A3F1
    STA ObjSpeedXHi,X           ; A3F3
    RTS                         ; A3F6
B1C1_A3F7:
    JMP TryNextEnemy1Direction  ; A3F7
TryEnemy1MoveRight:
; as TryEnemy1MoveUp for the cells to the right, StepEnemy1Right
    LDA Enemy1Row               ; A3FA
    STA Enemy1TestRow           ; A3FD
    LDA Enemy1Col               ; A400
    STA Enemy1TestCol           ; A403
    INC Enemy1TestCol           ; A406
    JSR ReadEnemy1TestCell      ; A409
    LDA CellValue               ; A40C
    BEQ B1C1_A3F7               ; A40F
    LDA Enemy1Row               ; A411
    STA Enemy1TestRow           ; A414
    DEC Enemy1TestRow           ; A417
    JSR ReadEnemy1TestCell      ; A41A
    LDA CellValue               ; A41D
    BEQ B1C1_A3F7               ; A420
    JSR StepEnemy1Right         ; A422
SetEnemy1VelocityRight:
; animation pointer, StopObjectY, X speed +1
    LDA #<B1C1_A2AD             ; A425
    STA ObjAnimListLo,X         ; A427
    LDA #>B1C1_A2AD             ; A42A
    STA ObjAnimListHi,X         ; A42C
    JSR StopObjectY             ; A42F
    LDA #$01                    ; A432
    STA ObjSpeedXLo,X           ; A434
    LDA #$00                    ; A437
    STA ObjSpeedXHi,X           ; A439
    RTS                         ; A43C
; data region $38243D-$38243D (unused): bank 1C1 $A43D: the opcode of JSR $B7F7 that begins the 4-byte routine at $A43D (JSR $B7F7 / RTS), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1C0-1C7 gives $A43D. Its only read flag is the dummy read after the RTS of SetEnemy1VelocityRight at $A43C
    .byte $20
; data region $38243E-$382440 (unused): bank 1C1 $A43E-$A440: the rest of a routine at $A43D (JSR $B7F7 / RTS, its first byte identified) after the RTS of SetEnemy1VelocityRight; no JSR/JMP operand, word or immediate pair gives $A43D
    .byte $F7,$B7,$60
B1C1_A441:
; data region $382441-$382449 (table): bank 1C1: object action record at $A441 (type 1): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B1C1_A451             ; A441
    .byte $10,$01,$00,$00,$00,$00,$08
; data region $38244A-$382450 (unused): bank 1C1 $A44A-$A450: frame list entries 1-7 of the object action record $A441 (type 1), whose frame count is 1 (+3): EVTActFun wraps the frame index at the count, and nothing else sets ObjAnimFrame for this object, so only entry 0 (+8) is read
    .byte $09,$0A,$0B,$0C,$0D,$0E,$0F
B1C1_A451:
; data region $382451-$382474 (code): bank 1C1 $A451-$A475: run handler $A451 of object action record $A441 (type 1, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    LDA MoverWaitTimer          ; A451
    BNE B1C1_A474               ; A454
    LDA #$00                    ; A456
    STA TimerSteps              ; A458
    LDA #$68                    ; A45B
    STA EVTYPosiL,X             ; A45D
    LDA #$0D                    ; A460
    STA Enemy1Row               ; A462
    LDA #$70                    ; A465
    STA EVTXPosiL,X             ; A467
    LDA #$0E                    ; A46A
    STA Enemy1Col               ; A46C
    LDA #$00                    ; A46F
    JSR SetObjectAction         ; A471
B1C1_A474:
    RTS                         ; A474
B1C1_A475:
; data region $382475-$382475 (table): first byte of a data block right after an RTS: the word at file $382005 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1C1_A477             ; A475
B1C1_A477:
    .addr B1C1_A479             ; A477
B1C1_A479:
    .addr B1C1_A47F             ; A479
    .addr B1C1_A4B5             ; A47B
; data region $38247D-$38247E (table): bank 1C1: object action table at $A479 (type 2): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1C1_A657             ; A47D
B1C1_A47F:
    .addr B1C1_A489             ; A47F
    .byte $10,$02,$00,$00,$00,$00,$10,$11
B1C1_A489:
    LDA TimerSteps              ; A489
    CMP #$05                    ; A48C
    BCC B1C1_A4B4               ; A48E
    LDA #$00                    ; A490
    STA ObjSpeedYFrac,X         ; A492
    LDA #$FE                    ; A495
    STA ObjSpeedYLo,X           ; A497
    LDA #$FF                    ; A49A
    STA ObjSpeedYHi,X           ; A49C
    LDA EVTYPosiL,X             ; A49F
    CMP #$50                    ; A4A2
    BNE B1C1_A4B4               ; A4A4
    LDA Enemy2Row               ; A4A6
    SEC                         ; A4A9
    SBC #$03                    ; A4AA
    STA Enemy2Row               ; A4AC
    LDA #$01                    ; A4AF
    JSR SetObjectAction         ; A4B1
B1C1_A4B4:
    RTS                         ; A4B4
B1C1_A4B5:
; data region $3824B5-$3824B5 (table): bank 1C1 $A4B5: the low byte of the handler address ($A4C9) that starts the record of object type 2, action 1 (action table word at $A47B). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E8DA, $E8E0, $E8E6 and $E8EC with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A4B6-$A4B8), which that code reaches only after loading byte 0 through the same pointer, so $A4B5 was read. Its own read flag is also the dummy read after the RTS at $A4B4
    .addr B1C1_A4C9             ; A4B5
    .byte $10,$02,$00,$00,$00,$00
B1C1_A4BD:
    .byte $10,$11
B1C1_A4BF:
    .byte $12,$13
B1C1_A4C1:
    .byte $14,$15
B1C1_A4C3:
    .byte $16,$17
B1C1_A4C5:
    JSR StopObjectMotion        ; A4C5
    RTS                         ; A4C8
B1C1_A4C9:
    LDA MoverWaitTimer          ; A4C9
    BNE B1C1_A4C5               ; A4CC
    LDA Enemy2Row               ; A4CE
    STA Enemy2TestRow           ; A4D1
    LDA Enemy2Col               ; A4D4
    STA Enemy2TestCol           ; A4D7
    LDA Enemy2StepCount         ; A4DA
    CMP #$07                    ; A4DD
    BCS B1C1_A4E4               ; A4DF
    JMP ContinueEnemy2Move      ; A4E1
B1C1_A4E4:
    LDA PushDir                 ; A4E4
    BEQ B1C1_A534               ; A4E7
    LDA Enemy2Row               ; A4E9
    CMP PlayerRow               ; A4EC
    BCS B1C1_A4FF               ; A4EF
    LDA PlayerRow               ; A4F1
    SEC                         ; A4F4
    SBC Enemy2Row               ; A4F5
    CMP #$02                    ; A4F8
    BCS B1C1_A534               ; A4FA
    JMP B1C1_A50A               ; A4FC
B1C1_A4FF:
    LDA Enemy2Row               ; A4FF
    SEC                         ; A502
    SBC PlayerRow               ; A503
    CMP #$02                    ; A506
    BCS B1C1_A534               ; A508
B1C1_A50A:
    LDA Enemy2Col               ; A50A
    CMP PlayerCol               ; A50D
    BCS B1C1_A520               ; A510
    LDA PlayerCol               ; A512
    SEC                         ; A515
    SBC Enemy2Col               ; A516
    CMP #$02                    ; A519
    BCS B1C1_A534               ; A51B
    JMP B1C1_A52B               ; A51D
B1C1_A520:
    LDA Enemy2Col               ; A520
    SEC                         ; A523
    SBC PlayerCol               ; A524
    CMP #$02                    ; A527
    BCS B1C1_A534               ; A529
B1C1_A52B:
    JSR AwardCatchBonus         ; A52B
    LDA #$02                    ; A52E
    JSR SetObjectAction         ; A530
    RTS                         ; A533
B1C1_A534:
    JSR ListEnemy2Directions    ; A534
    LDA #$00                    ; A537
    STA Enemy2DirIndex          ; A539
B1C1_A53C:
    JMP TryNextEnemy2Direction  ; A53C
TryEnemy2MoveUp:
; the two cells above enemy 2 ($05A0/$05A1) with ReadEnemy2TestCell; both open: StepEnemy2Up and SetEnemy2VelocityUp; a blocked cell goes to TryNextEnemy2Direction
    LDA Enemy2Row               ; A53F
    SEC                         ; A542
    SBC #$02                    ; A543
    STA Enemy2TestRow           ; A545
    JSR ReadEnemy2TestCell      ; A548
    LDA CellValue               ; A54B
    BEQ B1C1_A53C               ; A54E
    LDA Enemy2Row               ; A550
    SEC                         ; A553
    SBC #$02                    ; A554
    STA Enemy2TestRow           ; A556
    DEC Enemy2TestCol           ; A559
    JSR ReadEnemy2TestCell      ; A55C
    LDA CellValue               ; A55F
    BEQ B1C1_A53C               ; A562
    JSR StepEnemy2Up            ; A564
SetEnemy2VelocityUp:
; animation $A4BD, StopObjectX, Y speed -1
    LDA #<B1C1_A4BD             ; A567
    STA ObjAnimListLo,X         ; A569
    LDA #>B1C1_A4BD             ; A56C
    STA ObjAnimListHi,X         ; A56E
    JSR StopObjectX             ; A571
    LDA #$00                    ; A574
    STA ObjSpeedYFrac,X         ; A576
    LDA #$FF                    ; A579
    STA ObjSpeedYLo,X           ; A57B
    LDA #$FF                    ; A57E
    STA ObjSpeedYHi,X           ; A580
    RTS                         ; A583
TryEnemy2MoveDown:
; as TryEnemy2MoveUp for the cells below, StepEnemy2Down
    LDA Enemy2Row               ; A584
    STA Enemy2TestRow           ; A587
    LDA Enemy2Col               ; A58A
    STA Enemy2TestCol           ; A58D
    INC Enemy2TestRow           ; A590
    JSR ReadEnemy2TestCell      ; A593
    LDA CellValue               ; A596
    BEQ B1C1_A53C               ; A599
    LDA Enemy2Row               ; A59B
    STA Enemy2TestRow           ; A59E
    INC Enemy2TestRow           ; A5A1
    DEC Enemy2TestCol           ; A5A4
    JSR ReadEnemy2TestCell      ; A5A7
    LDA CellValue               ; A5AA
    BEQ B1C1_A53C               ; A5AD
    JSR StepEnemy2Down          ; A5AF
SetEnemy2VelocityDown:
; animation pointer, StopObjectX, Y speed +1
    LDA #<B1C1_A4BF             ; A5B2
    STA ObjAnimListLo,X         ; A5B4
    LDA #>B1C1_A4BF             ; A5B7
    STA ObjAnimListHi,X         ; A5B9
    JSR StopObjectX             ; A5BC
    LDA #$01                    ; A5BF
    STA ObjSpeedYLo,X           ; A5C1
    LDA #$00                    ; A5C4
    STA ObjSpeedYHi,X           ; A5C6
    RTS                         ; A5C9
TryEnemy2MoveLeft:
; as TryEnemy2MoveUp for the cells to the left, StepEnemy2Left
    LDA Enemy2Row               ; A5CA
    STA Enemy2TestRow           ; A5CD
    LDA Enemy2Col               ; A5D0
    SEC                         ; A5D3
    SBC #$02                    ; A5D4
    STA Enemy2TestCol           ; A5D6
    JSR ReadEnemy2TestCell      ; A5D9
    LDA CellValue               ; A5DC
    BEQ B1C1_A60D               ; A5DF
    LDA Enemy2Row               ; A5E1
    STA Enemy2TestRow           ; A5E4
    DEC Enemy2TestRow           ; A5E7
    JSR ReadEnemy2TestCell      ; A5EA
    LDA CellValue               ; A5ED
    BEQ B1C1_A60D               ; A5F0
    JSR StepEnemy2Left          ; A5F2
SetEnemy2VelocityLeft:
; animation pointer, StopObjectY, X speed -1
    LDA #<B1C1_A4C1             ; A5F5
    STA ObjAnimListLo,X         ; A5F7
    LDA #>B1C1_A4C1             ; A5FA
    STA ObjAnimListHi,X         ; A5FC
    JSR StopObjectY             ; A5FF
    LDA #$FF                    ; A602
    STA ObjSpeedXLo,X           ; A604
    LDA #$FF                    ; A607
    STA ObjSpeedXHi,X           ; A609
    RTS                         ; A60C
B1C1_A60D:
    JMP TryNextEnemy2Direction  ; A60D
TryEnemy2MoveRight:
; as TryEnemy2MoveUp for the cells to the right, StepEnemy2Right
    LDA Enemy2Row               ; A610
    STA Enemy2TestRow           ; A613
    LDA Enemy2Col               ; A616
    STA Enemy2TestCol           ; A619
    INC Enemy2TestCol           ; A61C
    JSR ReadEnemy2TestCell      ; A61F
    LDA CellValue               ; A622
    BEQ B1C1_A60D               ; A625
    LDA Enemy2Row               ; A627
    STA Enemy2TestRow           ; A62A
    DEC Enemy2TestRow           ; A62D
    JSR ReadEnemy2TestCell      ; A630
    LDA CellValue               ; A633
    BEQ B1C1_A60D               ; A636
    JSR StepEnemy2Right         ; A638
SetEnemy2VelocityRight:
; animation pointer, StopObjectY, X speed +1
    LDA #<B1C1_A4C3             ; A63B
    STA ObjAnimListLo,X         ; A63D
    LDA #>B1C1_A4C3             ; A640
    STA ObjAnimListHi,X         ; A642
    JSR StopObjectY             ; A645
    LDA #$01                    ; A648
    STA ObjSpeedXLo,X           ; A64A
    LDA #$00                    ; A64D
    STA ObjSpeedXHi,X           ; A64F
    RTS                         ; A652
; data region $382653-$382653 (unused): bank 1C1 $A653: the opcode of JSR $B7F7 that begins the 4-byte routine at $A653 (JSR $B7F7 / RTS), which the next line identifies and which nothing calls; no operand, word or immediate pair in banks 1C0-1C7 gives $A653. Its only read flag is the dummy read after the RTS of SetEnemy2VelocityRight at $A652
    .byte $20
; data region $382654-$382656 (unused): bank 1C1 $A654-$A656: the rest of a routine at $A653 (JSR $B7F7 / RTS, its first byte identified) after the RTS of SetEnemy2VelocityRight; no JSR/JMP operand, word or immediate pair gives $A653
    .byte $F7,$B7,$60
B1C1_A657:
; data region $382657-$38265F (table): bank 1C1: object action record at $A657 (type 2): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B1C1_A667             ; A657
    .byte $10,$01,$00,$00,$00,$00,$10
; data region $382660-$382666 (unused): bank 1C1 $A660-$A666: frame list entries 1-7 of the object action record $A657 (type 2), whose frame count is 1: only entry 0 is read (see $38244A)
    .byte $11,$12,$13,$14,$15,$16,$17
B1C1_A667:
; data region $382667-$38268A (code): bank 1C1 $A667-$A68B: run handler $A667 of object action record $A657 (type 2, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    LDA MoverWaitTimer          ; A667
    BNE B1C1_A68A               ; A66A
    LDA #$00                    ; A66C
    STA TimerSteps              ; A66E
    LDA #$68                    ; A671
    STA EVTYPosiL,X             ; A673
    LDA #$0D                    ; A676
    STA Enemy2Row               ; A678
    LDA #$A0                    ; A67B
    STA EVTXPosiL,X             ; A67D
    LDA #$14                    ; A680
    STA Enemy2Col               ; A682
    LDA #$00                    ; A685
    JSR SetObjectAction         ; A687
B1C1_A68A:
    RTS                         ; A68A
B1C1_A68B:
; data region $38268B-$38268B (table): first byte of a data block right after an RTS: the word at file $382007 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1C1_A68D             ; A68B
B1C1_A68D:
    .addr B1C1_A68F             ; A68D
B1C1_A68F:
    .addr B1C1_A693             ; A68F
    .addr B1C1_A6D0             ; A691
B1C1_A693:
    .addr B1C1_A6A0             ; A693
    .byte $10,$01,$00,$00,$00,$00,$18
B1C1_A69C:
    JSR StopObjectMotion        ; A69C
    RTS                         ; A69F
B1C1_A6A0:
    LDA MoverWaitTimer          ; A6A0
    BNE B1C1_A69C               ; A6A3
    LDA ObjInitByte15,X         ; A6A5
    BEQ B1C1_A6CF               ; A6A8
    LDA #$00                    ; A6AA
    STA ObjSpeedYFrac,X         ; A6AC
    LDA #$02                    ; A6AF
    STA ObjSpeedYLo,X           ; A6B1
    LDA #$00                    ; A6B4
    STA ObjSpeedYHi,X           ; A6B6
    LDA EVTYPosiL,X             ; A6B9
    CMP #$90                    ; A6BC
    BCC B1C1_A6CF               ; A6BE
    LDA #$00                    ; A6C0
    STA ObjInitByte15,X         ; A6C2
    LDA #$02                    ; A6C5
    STA PushState               ; A6C7
    LDA #$01                    ; A6CA
    JSR SetObjectAction         ; A6CC
B1C1_A6CF:
    RTS                         ; A6CF
B1C1_A6D0:
; data region $3826D0-$3826D0 (table): bank 1C1 $A6D0: the low byte of the handler address ($A6DD) that starts the record of object type 3, action 1 (action table word at $A691). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E8DA, $E8E0, $E8E6 and $E8EC with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A6D1-$A6D3), which that code reaches only after loading byte 0 through the same pointer, so $A6D0 was read. Its own read flag is also the dummy read after the RTS at $A6CF
    .addr B1C1_A6DD             ; A6D0
    .byte $10,$01,$00,$00,$00,$00,$19
B1C1_A6D9:
    JSR StopObjectMotion        ; A6D9
    RTS                         ; A6DC
B1C1_A6DD:
    LDA MoverWaitTimer          ; A6DD
    BNE B1C1_A6D9               ; A6E0
    LDA ObjInitByte15,X         ; A6E2
    BEQ B1C1_A70C               ; A6E5
    LDA #$00                    ; A6E7
    STA ObjSpeedYFrac,X         ; A6E9
    LDA #$FE                    ; A6EC
    STA ObjSpeedYLo,X           ; A6EE
    LDA #$FF                    ; A6F1
    STA ObjSpeedYHi,X           ; A6F3
    LDA EVTYPosiL,X             ; A6F6
    CMP #$42                    ; A6F9
    BCS B1C1_A6CF               ; A6FB
    LDA #$02                    ; A6FD
    STA PushState               ; A6FF
    LDA #$00                    ; A702
    STA ObjInitByte15,X         ; A704
    LDA #$00                    ; A707
    JSR SetObjectAction         ; A709
B1C1_A70C:
    RTS                         ; A70C
B1C1_A70D:
; data region $38270D-$38270D (table): bank 1C1 $A70D: the low byte of the first word ($A70F, animation-set group 0) of object type 4's table, which the type table word at $A009 points to. EVTCVTFun reads it by LDA ($02),Y at $E8A8 with Y = 0 and the high byte $A70E by LDA ($02),Y at $E8AD with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A70E only as the second byte of this word); recordings read $A70E, so the load before it read $A70D. Its own read flag is also the dummy read after the RTS at $A70C
    .addr B1C1_A70F             ; A70D
B1C1_A70F:
    .addr B1C1_A711             ; A70F
B1C1_A711:
    .addr B1C1_A715             ; A711
; data region $382713-$382714 (table): bank 1C1: object action table at $A711 (type 4): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1C1_A752             ; A713
B1C1_A715:
    .addr B1C1_A722             ; A715
    .byte $10,$01,$00,$00,$00,$00,$1A
B1C1_A71E:
    JSR StopObjectMotion        ; A71E
    RTS                         ; A721
B1C1_A722:
    LDA MoverWaitTimer          ; A722
    BNE B1C1_A71E               ; A725
    LDA ObjInitByte15,X         ; A727
    BEQ B1C1_A751               ; A72A
    LDA #$00                    ; A72C
    STA ObjSpeedXFrac,X         ; A72E
    LDA #$02                    ; A731
    STA ObjSpeedXLo,X           ; A733
    LDA #$00                    ; A736
    STA ObjSpeedXHi,X           ; A738
    LDA EVTXPosiL,X             ; A73B
    CMP #$B8                    ; A73E
    BCC B1C1_A751               ; A740
    LDA #$02                    ; A742
    STA PushState               ; A744
    LDA #$00                    ; A747
    STA ObjInitByte15,X         ; A749
    LDA #$01                    ; A74C
    JSR SetObjectAction         ; A74E
B1C1_A751:
    RTS                         ; A751
B1C1_A752:
; data region $382752-$382752 (table): bank 1C1 $A752: the low byte of the handler address ($A75F) that starts the record of object type 4, action 1 (action table word at $A713); the next line holds the rest of the record. EVTCVTFun reads it by LDA ($04),Y at $E8DA with Y = 0 when an object of type 4 takes action 1. No recording did (record bytes 1-3, read right after it, have no read flag): the byte's read flag is the dummy read after the RTS at $A751
    .addr B1C1_A75F             ; A752
    .byte $10,$01,$00,$00,$00,$00,$1B
B1C1_A75B:
; data region $38275B-$38278E (code): bank 1C1 $A75B-$A78F: run handler $A75F of object action record $A752 (type 4, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    JSR StopObjectMotion        ; A75B
    RTS                         ; A75E
B1C1_A75F:
    LDA MoverWaitTimer          ; A75F
    BNE B1C1_A75B               ; A762
    LDA ObjInitByte15,X         ; A764
    BEQ B1C1_A78E               ; A767
    LDA #$00                    ; A769
    STA ObjSpeedXFrac,X         ; A76B
    LDA #$FE                    ; A76E
    STA ObjSpeedXLo,X           ; A770
    LDA #$FF                    ; A773
    STA ObjSpeedXHi,X           ; A775
    LDA EVTXPosiL,X             ; A778
    CMP #$6A                    ; A77B
    BCS B1C1_A78E               ; A77D
    LDA #$02                    ; A77F
    STA PushState               ; A781
    LDA #$00                    ; A784
    STA ObjInitByte15,X         ; A786
    LDA #$00                    ; A789
    JSR SetObjectAction         ; A78B
B1C1_A78E:
    RTS                         ; A78E
B1C1_A78F:
; data region $38278F-$38278F (table): first byte of a data block right after an RTS: the word at file $38200B points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1C1_A791             ; A78F
B1C1_A791:
    .addr B1C1_A793             ; A791
B1C1_A793:
    .addr B1C1_A799             ; A793
    .addr B1C1_A7B2             ; A795
; data region $382797-$382798 (table): bank 1C1: object action table at $A793 (type 5): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1C1_A8BD             ; A797
B1C1_A799:
    .addr B1C1_A7A2             ; A799
    .byte $10,$01,$00,$00,$00,$00,$FF
B1C1_A7A2:
    LDA EraserTimer             ; A7A2
    CMP #$30                    ; A7A5
    BCC B1C1_A7B1               ; A7A7
    JSR PlaceEraserObject       ; A7A9
    LDA #$01                    ; A7AC
    JSR SetObjectAction         ; A7AE
B1C1_A7B1:
    RTS                         ; A7B1
B1C1_A7B2:
; data region $3827B2-$3827B2 (table): bank 1C1 $A7B2: the low byte of the handler address ($A7C0) that starts the record of object type 5, action 1 (action table word at $A795). EVTCVTFun reads record bytes 0-3 in a row by LDA ($04),Y at $E8DA, $E8E0, $E8E6 and $E8EC with Y = 0-3 (handler low and high, ticks, frame count); recordings read bytes 1-3 ($A7B3-$A7B5), which that code reaches only after loading byte 0 through the same pointer, so $A7B2 was read. Its own read flag is also the dummy read after the RTS at $A7B1
    .addr B1C1_A7C0             ; A7B2
    .byte $10,$02,$00,$00,$00,$00,$1D,$1E
B1C1_A7BC:
    JSR StopObjectMotion        ; A7BC
    RTS                         ; A7BF
B1C1_A7C0:
    LDA MoverWaitTimer          ; A7C0
    BNE B1C1_A7BC               ; A7C3
    LDA ObjHitBy,X              ; A7C5
    AND #$40                    ; A7C8
    BEQ B1C1_A7D5               ; A7CA
    JSR AwardCatchBonus         ; A7CC
    LDA #$02                    ; A7CF
    JSR SetObjectAction         ; A7D1
    RTS                         ; A7D4
B1C1_A7D5:
    JSR StepEraserObject        ; A7D5
    LDA ObjInitByte15,X         ; A7D8
    AND #$04                    ; A7DB
    BEQ B1C1_A7FA               ; A7DD
    LDA EraserStepsLeft         ; A7DF
    BEQ B1C1_A860               ; A7E2
    JSR StopObjectX             ; A7E4
    LDA #$80                    ; A7E7
    STA ObjSpeedYFrac,X         ; A7E9
    LDA #$00                    ; A7EC
    STA ObjSpeedYLo,X           ; A7EE
    LDA #$00                    ; A7F1
    STA ObjSpeedYHi,X           ; A7F3
    DEC EraserStepsLeft         ; A7F6
    RTS                         ; A7F9
B1C1_A7FA:
    LDA ObjInitByte15,X         ; A7FA
    AND #$08                    ; A7FD
    BEQ B1C1_A81C               ; A7FF
    LDA EraserStepsLeft         ; A801
    BEQ B1C1_A860               ; A804
    JSR StopObjectX             ; A806
    LDA #$80                    ; A809
    STA ObjSpeedYFrac,X         ; A80B
    LDA #$FF                    ; A80E
    STA ObjSpeedYLo,X           ; A810
    LDA #$FF                    ; A813
    STA ObjSpeedYHi,X           ; A815
    DEC EraserStepsLeft         ; A818
    RTS                         ; A81B
B1C1_A81C:
    LDA ObjInitByte15,X         ; A81C
    AND #$02                    ; A81F
    BEQ B1C1_A83E               ; A821
    LDA EraserStepsLeft         ; A823
    BEQ B1C1_A860               ; A826
    JSR StopObjectY             ; A828
    LDA #$80                    ; A82B
    STA ObjSpeedXFrac,X         ; A82D
    LDA #$FF                    ; A830
    STA ObjSpeedXLo,X           ; A832
    LDA #$FF                    ; A835
    STA ObjSpeedXHi,X           ; A837
    DEC EraserStepsLeft         ; A83A
    RTS                         ; A83D
B1C1_A83E:
    LDA ObjInitByte15,X         ; A83E
    AND #$01                    ; A841
    BEQ B1C1_A890               ; A843
    LDA EraserStepsLeft         ; A845
    BEQ B1C1_A860               ; A848
    JSR StopObjectY             ; A84A
    LDA #$80                    ; A84D
    STA ObjSpeedXFrac,X         ; A84F
    LDA #$00                    ; A852
    STA ObjSpeedXLo,X           ; A854
    LDA #$00                    ; A857
    STA ObjSpeedXHi,X           ; A859
    DEC EraserStepsLeft         ; A85C
    RTS                         ; A85F
B1C1_A860:
    LDA EraserLeg               ; A860
    BNE B1C1_A890               ; A863
    JSR StopObjectMotion        ; A865
    INC EraserLeg               ; A868
    LDA EraserDirB              ; A86B
    STA ObjInitByte15,X         ; A86E
    LDA EraserStepsB            ; A871
    STA EraserStepsLeft         ; A874
    LDA EraserTilePosB          ; A877
    STA EraserTilePos           ; A87A
    LDA EraserTilePosB+1        ; A87D
    STA EraserTilePos+1         ; A880
    LDA EraserCellPosB          ; A883
    STA EraserCellPos           ; A886
    LDA EraserCellPosB+1        ; A889
    STA EraserCellPos+1         ; A88C
    RTS                         ; A88F
B1C1_A890:
    JSR StopObjectMotion        ; A890
    LDA #$00                    ; A893
    STA EraserLeg               ; A895
    LDA EraserDirA              ; A898
    STA ObjInitByte15,X         ; A89B
    LDA EraserStepsA            ; A89E
    STA EraserStepsLeft         ; A8A1
    LDA EraserTilePosA          ; A8A4
    STA EraserTilePos           ; A8A7
    LDA EraserTilePosA+1        ; A8AA
    STA EraserTilePos+1         ; A8AD
    LDA EraserCellPosA          ; A8B0
    STA EraserCellPos           ; A8B3
    LDA EraserCellPosA+1        ; A8B6
    STA EraserCellPos+1         ; A8B9
    RTS                         ; A8BC
B1C1_A8BD:
; data region $3828BD-$3828BD (table): bank 1C1 $A8BD: the low byte of the handler address ($A8C8) that starts the record of object type 5, action 2 (action table word at $A797); the next line holds the rest of the record. EVTCVTFun reads it by LDA ($04),Y at $E8DA with Y = 0 when an object of type 5 takes action 2. No recording did (record bytes 1-3, read right after it, have no read flag): the byte's read flag is the dummy read after the RTS at $A8BC
    .addr B1C1_A8C8             ; A8BD
    .byte $10,$01,$00,$00,$00,$00,$1D
; data region $3828C6-$3828C6 (unused): bank 1C1 $A8C6: frame list entry 1 of the object action record $A8BD (type 5), whose frame count is 1: only entry 0 ($A8C5) is read (see $38244A)
    .byte $1E
B1C1_A8C7:
; data region $3828C7-$3828DA (code): bank 1C1 $A8C7-$A8DB: run handler $A8C8 of object action record $A8BD (type 5, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    RTS                         ; A8C7
B1C1_A8C8:
    LDA MoverWaitTimer          ; A8C8
    BNE B1C1_A8C7               ; A8CB
    LDA #$00                    ; A8CD
    STA EraserTimer             ; A8CF
    STA EraserLeg               ; A8D2
    LDA #$00                    ; A8D5
    JSR SetObjectAction         ; A8D7
    RTS                         ; A8DA
B1C1_A8DB:
; data region $3828DB-$3828DB (table): first byte of a data block right after an RTS: the word at file $38200D points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1C1_A8DD             ; A8DB
B1C1_A8DD:
    .addr B1C1_A8DF             ; A8DD
B1C1_A8DF:
    .addr B1C1_A8E1             ; A8DF
B1C1_A8E1:
    .addr B1C1_A8EA             ; A8E1
    .byte $80,$01,$00,$00,$00,$00,$1C
B1C1_A8EA:
    LDA PauseState              ; A8EA
    BNE B1C1_A8F2               ; A8EC
    JSR ClearObject             ; A8EE
    RTS                         ; A8F1
B1C1_A8F2:
    LDA #$80                    ; A8F2
    STA EVTSpeed,X              ; A8F4
    LDA #$50                    ; A8F7
    STA EVTDispY,X              ; A8F9
    LDA #$88                    ; A8FC
    STA EVTDispX,X              ; A8FE
    LDA ObjFrame,X              ; A901
    CMP #$FF                    ; A904
    BEQ B1C1_A90C               ; A906
    LDA #$80                    ; A908
    STA PauseState              ; A90A
B1C1_A90C:
    RTS                         ; A90C
B1C1_A90D:
; data region $38290D-$38290D (table): bank 1C1 $A90D: the low byte of the first word ($A90F, animation-set group 0) of object type 7's table, which the type table word at $A00F points to. EVTCVTFun reads it by LDA ($02),Y at $E8A8 with Y = 0 and the high byte $A90E by LDA ($02),Y at $E8AD with Y = 1 of the same pointer ($02/$03 = the type's word + 2 * (ObjAnimSet >> 4), so it moves in steps of 2 and reaches $A90E only as the second byte of this word); recordings read $A90E, so the load before it read $A90D. Its own read flag is also the dummy read after the RTS at $A90C
    .addr B1C1_A90F             ; A90D
B1C1_A90F:
    .addr B1C1_A911             ; A90F
B1C1_A911:
    .addr B1C1_A915             ; A911
; data region $382913-$382914 (table): bank 1C1: object action table at $A911 (type 7): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1C1_A929             ; A913
B1C1_A915:
    .addr B1C1_A91E             ; A915
    .byte $10,$01,$00,$00,$00,$00,$FF
B1C1_A91E:
    LDA MoverWaitTimer          ; A91E
    BEQ B1C1_A928               ; A921
    LDA #$01                    ; A923
    JSR SetObjectAction         ; A925
B1C1_A928:
    RTS                         ; A928
B1C1_A929:
; data region $382929-$382929 (table): bank 1C1 $A929: the low byte of the handler address ($A93B) that starts the record of object type 7, action 1 (action table word at $A913); the next line holds the rest of the record. EVTCVTFun reads it by LDA ($04),Y at $E8DA with Y = 0 when an object of type 7 takes action 1. No recording did (record bytes 1-3, read right after it, have no read flag): the byte's read flag is the dummy read after the RTS at $A928
    .addr B1C1_A93B             ; A929
    .byte $10,$01,$00,$00,$00,$00,$1F
; data region $382932-$38293A (table): bank 1C1 $A932-$A93A: frame list entries 1-9 (digit frames) of the object action record $A929 (type 7, frame count 1): its run handler $A93B sets EVTConvert bit 4 (animation held) and copies BonusDigits ($05BC) into ObjAnimFrame (STA $08F0,X at $A94B), so EVTActFun reads entry +8 + digit
    .byte $20,$21,$22,$23,$24,$25,$26,$27,$28
B1C1_A93B:
; data region $38293B-$382954 (code): bank 1C1 $A93B-$A955: run handler $A93B of object action record $A929 (type 7, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    LDA MoverWaitTimer          ; A93B
    BEQ B1C1_A94F               ; A93E
    LDA EVTConvert,X            ; A940
    ORA #$10                    ; A943
    STA EVTConvert,X            ; A945
    LDA BonusDigits             ; A948
    STA ObjAnimFrame,X          ; A94B
    RTS                         ; A94E
B1C1_A94F:
    LDA #$00                    ; A94F
    JSR SetObjectAction         ; A951
    RTS                         ; A954
B1C1_A955:
; data region $382955-$382955 (table): first byte of a data block right after an RTS: the word at file $382011 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1C1_A957             ; A955
B1C1_A957:
    .addr B1C1_A959             ; A957
B1C1_A959:
    .addr B1C1_A95D             ; A959
; data region $38295B-$38295C (table): bank 1C1: object action table at $A959 (type 8): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1C1_A971             ; A95B
B1C1_A95D:
    .addr B1C1_A966             ; A95D
    .byte $10,$01,$00,$00,$00,$00,$FF
B1C1_A966:
    LDA MoverWaitTimer          ; A966
    BEQ B1C1_A970               ; A969
    LDA #$01                    ; A96B
    JSR SetObjectAction         ; A96D
B1C1_A970:
    RTS                         ; A970
B1C1_A971:
; data region $382971-$382971 (table): bank 1C1 $A971: the low byte of the handler address ($A983) that starts the record of object type 8, action 1 (action table word at $A95B); the next line holds the rest of the record. EVTCVTFun reads it by LDA ($04),Y at $E8DA with Y = 0 when an object of type 8 takes action 1. No recording did (record bytes 1-3, read right after it, have no read flag): the byte's read flag is the dummy read after the RTS at $A970
    .addr B1C1_A983             ; A971
    .byte $10,$01,$00,$00,$00,$00,$1F
; data region $38297A-$382982 (table): bank 1C1 $A97A-$A982: frame list entries 1-9 (digit frames) of the object action record $A971 (type 8): its handler $A983 copies BonusDigits+1 ($05BD) into ObjAnimFrame (STA $08F0,X at $A993) with the animation held, so EVTActFun reads entry +8 + digit
    .byte $20,$21,$22,$23,$24,$25,$26,$27,$28
B1C1_A983:
; data region $382983-$38299C (code): bank 1C1 $A983-$A99D: run handler $A983 of object action record $A971 (type 8, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    LDA MoverWaitTimer          ; A983
    BEQ B1C1_A997               ; A986
    LDA EVTConvert,X            ; A988
    ORA #$10                    ; A98B
    STA EVTConvert,X            ; A98D
    LDA BonusDigits+1           ; A990
    STA ObjAnimFrame,X          ; A993
    RTS                         ; A996
B1C1_A997:
    LDA #$00                    ; A997
    JSR SetObjectAction         ; A999
    RTS                         ; A99C
B1C1_A99D:
; data region $38299D-$38299D (table): first byte of a data block right after an RTS: the word at file $382013 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1C1_A99F             ; A99D
B1C1_A99F:
    .addr B1C1_A9A1             ; A99F
B1C1_A9A1:
    .addr B1C1_A9A5             ; A9A1
; data region $3829A3-$3829A4 (table): bank 1C1: object action table at $A9A1 (type 9): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1C1_A9B9             ; A9A3
B1C1_A9A5:
    .addr B1C1_A9AE             ; A9A5
    .byte $10,$01,$00,$00,$00,$00,$FF
B1C1_A9AE:
    LDA MoverWaitTimer          ; A9AE
    BEQ B1C1_A9B8               ; A9B1
    LDA #$01                    ; A9B3
    JSR SetObjectAction         ; A9B5
B1C1_A9B8:
    RTS                         ; A9B8
B1C1_A9B9:
; data region $3829B9-$3829B9 (table): bank 1C1 $A9B9: the low byte of the handler address ($A9CB) that starts the record of object type 9, action 1 (action table word at $A9A3); the next line holds the rest of the record. EVTCVTFun reads it by LDA ($04),Y at $E8DA with Y = 0 when an object of type 9 takes action 1. No recording did (record bytes 1-3, read right after it, have no read flag): the byte's read flag is the dummy read after the RTS at $A9B8
    .addr B1C1_A9CB             ; A9B9
    .byte $10,$01,$00,$00,$00,$00,$1F
; data region $3829C2-$3829CA (table): bank 1C1 $A9C2-$A9CA: frame list entries 1-9 (digit frames) of the object action record $A9B9 (type 9): its handler copies BonusDigits+2 ($05BE) into ObjAnimFrame (STA $08F0,X at $A9DB) with the animation held, so EVTActFun reads entry +8 + digit
    .byte $20,$21,$22,$23,$24,$25,$26,$27,$28
B1C1_A9CB:
; data region $3829CB-$3829E4 (code): bank 1C1 $A9CB-$A9E5: run handler $A9CB of object action record $A9B9 (type 9, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    LDA MoverWaitTimer          ; A9CB
    BEQ B1C1_A9DF               ; A9CE
    LDA EVTConvert,X            ; A9D0
    ORA #$10                    ; A9D3
    STA EVTConvert,X            ; A9D5
    LDA BonusDigits+2           ; A9D8
    STA ObjAnimFrame,X          ; A9DB
    RTS                         ; A9DE
B1C1_A9DF:
    LDA #$00                    ; A9DF
    JSR SetObjectAction         ; A9E1
    RTS                         ; A9E4
B1C1_A9E5:
; data region $3829E5-$3829E5 (table): first byte of a data block right after an RTS: the word at file $382015 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1C1_A9E7             ; A9E5
B1C1_A9E7:
    .addr B1C1_A9E9             ; A9E7
B1C1_A9E9:
    .addr B1C1_A9ED             ; A9E9
; data region $3829EB-$3829EC (table): bank 1C1: object action table at $A9E9 (type 10): words indexed by EVTAction * 2 in EVTCVTFun
    .addr B1C1_AA01             ; A9EB
B1C1_A9ED:
    .addr B1C1_A9F6             ; A9ED
    .byte $10,$01,$00,$00,$00,$00,$FF
B1C1_A9F6:
    LDA MoverWaitTimer          ; A9F6
    BEQ B1C1_AA00               ; A9F9
    LDA #$01                    ; A9FB
    JSR SetObjectAction         ; A9FD
B1C1_AA00:
    RTS                         ; AA00
B1C1_AA01:
; data region $382A01-$382A01 (table): bank 1C1 $AA01: the low byte of the handler address ($AA13) that starts the record of object type 10, action 1 (action table word at $A9EB); the next line holds the rest of the record. EVTCVTFun reads it by LDA ($04),Y at $E8DA with Y = 0 when an object of type 10 takes action 1. No recording did (record bytes 1-3, read right after it, have no read flag): the byte's read flag is the dummy read after the RTS at $AA00
    .addr B1C1_AA13             ; AA01
    .byte $10,$01,$00,$00,$00,$00,$1F
; data region $382A0A-$382A12 (table): bank 1C1 $AA0A-$AA12: frame list entries 1-9 (digit frames) of the object action record $AA01 (type 10): its handler copies BonusDigits+3 ($05BF) into ObjAnimFrame (STA $08F0,X at $AA23) with the animation held, so EVTActFun reads entry +8 + digit
    .byte $20,$21,$22,$23,$24,$25,$26,$27,$28
B1C1_AA13:
; data region $382A13-$382A2C (code): bank 1C1 $AA13-$AA2D: run handler $AA13 of object action record $AA01 (type 10, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    LDA MoverWaitTimer          ; AA13
    BEQ B1C1_AA27               ; AA16
    LDA EVTConvert,X            ; AA18
    ORA #$10                    ; AA1B
    STA EVTConvert,X            ; AA1D
    LDA BonusDigits+3           ; AA20
    STA ObjAnimFrame,X          ; AA23
    RTS                         ; AA26
B1C1_AA27:
    LDA #$00                    ; AA27
    JSR SetObjectAction         ; AA29
    RTS                         ; AA2C
B1C1_AA2D:
; data region $382A2D-$382A2D (table): first byte of a data block right after an RTS: the word at file $382017 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1C1_AA2F             ; AA2D
B1C1_AA2F:
    .addr B1C1_AA31             ; AA2F
B1C1_AA31:
    .addr B1C1_AA33             ; AA31
B1C1_AA33:
    .addr B1C1_AA45             ; AA33
    .byte $10,$01,$00,$00,$00,$00
; data region $382A3B-$382A3B (table): bank 1C1: object action record at $AA33 (type 11): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .byte $1F,$20,$21,$22,$23,$24,$25,$26,$27,$28
B1C1_AA45:
    LDA EVTConvert,X            ; AA45
    ORA #$10                    ; AA48
    STA EVTConvert,X            ; AA4A
    LDA LivesLeft               ; AA4D
    STA ObjAnimFrame,X          ; AA50
    RTS                         ; AA53
StepPlayerUp:
; player row $0582 - 1, direction $0588 = 8; at cell ($11, 2) wraps to row $1D
    LDA PlayerRow               ; AA54
    CMP #$02                    ; AA57
    BNE B1C1_AA91               ; AA59
    LDA PlayerCol               ; AA5B
    CMP #$11                    ; AA5E
    BNE B1C1_AA91               ; AA60
    LDA #$1B                    ; AA62
    STA DrawCellRow             ; AA64
    LDA #$11                    ; AA67
    LDA DrawCellCol             ; AA69
    JSR DrawMazeBlock           ; AA6C
    LDA #$90                    ; AA6F
    CLC                         ; AA71
    ADC #$00                    ; AA72
    STA $00                     ; AA74
    LDA #$03                    ; AA76
    ADC #$0C                    ; AA78
    STA $01                     ; AA7A
    LDY #$00                    ; AA7C
    LDA #$02                    ; AA7E
    STA ($00),Y                 ; AA80
    LDA #$1D                    ; AA82
    STA PlayerRow               ; AA84
    LDA #$E8                    ; AA87
    STA EVTYPosiL,X             ; AA89
    LDA #$00                    ; AA8C
    STA ObjYHi,X                ; AA8E
B1C1_AA91:
    LDA #$00                    ; AA91
    STA PlayerStepCount         ; AA93
    STA PlayerStepFlag          ; AA96
    LDA PlayerRow               ; AA99
    STA DrawCellRow             ; AA9C
    DEC DrawCellRow             ; AA9F
    LDA PlayerCol               ; AAA2
    STA DrawCellCol             ; AAA5
    DEC DrawCellCol             ; AAA8
    DEC PlayerRow               ; AAAB
    STA PlayerTestRow           ; AAAE
    LDA #$08                    ; AAB1
    STA PlayerDir               ; AAB3
    RTS                         ; AAB6
StepPlayerDown:
; player row + 1, direction 4; at cell ($11, $1C) wraps to row 1
    LDA PlayerRow               ; AAB7
    CMP #$1C                    ; AABA
    BNE B1C1_AAF4               ; AABC
    LDA PlayerCol               ; AABE
    CMP #$11                    ; AAC1
    BNE B1C1_AAF4               ; AAC3
    LDA #$01                    ; AAC5
    STA DrawCellRow             ; AAC7
    LDA #$11                    ; AACA
    LDA DrawCellCol             ; AACC
    JSR DrawMazeBlock           ; AACF
    LDA #$30                    ; AAD2
    CLC                         ; AAD4
    ADC #$00                    ; AAD5
    STA $00                     ; AAD7
    LDA #$00                    ; AAD9
    ADC #$0C                    ; AADB
    STA $01                     ; AADD
    LDY #$00                    ; AADF
    LDA #$02                    ; AAE1
    STA ($00),Y                 ; AAE3
    LDA #$01                    ; AAE5
    STA PlayerRow               ; AAE7
    LDA #$08                    ; AAEA
    STA EVTYPosiL,X             ; AAEC
    LDA #$00                    ; AAEF
    STA ObjYHi,X                ; AAF1
B1C1_AAF4:
    LDA #$00                    ; AAF4
    STA PlayerStepCount         ; AAF6
    STA PlayerStepFlag          ; AAF9
    LDA PlayerRow               ; AAFC
    STA DrawCellRow             ; AAFF
    DEC DrawCellRow             ; AB02
    LDA PlayerCol               ; AB05
    STA DrawCellCol             ; AB08
    DEC DrawCellCol             ; AB0B
    INC PlayerRow               ; AB0E
    STA PlayerTestRow           ; AB11
    LDA #$04                    ; AB14
    STA PlayerDir               ; AB16
    RTS                         ; AB19
StepPlayerLeft:
; player column $0581 - 1, direction 2; at cells (4, $0A) and (4, $17) wraps to column $1F
    LDA PlayerRow               ; AB1A
    CMP #$0A                    ; AB1D
    BNE B1C1_AB58               ; AB1F
    LDA PlayerCol               ; AB21
    CMP #$04                    ; AB24
    BNE B1C1_AB58               ; AB26
    LDA $5100                   ; AB28
    LDA #$02                    ; AB2B
    STA $03                     ; AB2D
    LDA #$7A                    ; AB2F
    STA $02                     ; AB31
    JSR QueueMazeBlock          ; AB33
    LDA #$3E                    ; AB36
    CLC                         ; AB38
    ADC #$00                    ; AB39
    STA $00                     ; AB3B
    LDA #$01                    ; AB3D
    ADC #$0C                    ; AB3F
    STA $01                     ; AB41
    LDY #$00                    ; AB43
    LDA #$02                    ; AB45
    STA ($00),Y                 ; AB47
    LDA #$1F                    ; AB49
    STA PlayerCol               ; AB4B
    LDA #$F8                    ; AB4E
    STA EVTXPosiL,X             ; AB50
    LDA #$00                    ; AB53
    STA ObjXHi,X                ; AB55
B1C1_AB58:
    LDA PlayerRow               ; AB58
    CMP #$17                    ; AB5B
    BNE B1C1_AB93               ; AB5D
    LDA PlayerCol               ; AB5F
    CMP #$04                    ; AB62
    BNE B1C1_AB93               ; AB64
    LDA #$05                    ; AB66
    STA $03                     ; AB68
    LDA #$BA                    ; AB6A
    STA $02                     ; AB6C
    JSR QueueMazeBlock          ; AB6E
    LDA #$DE                    ; AB71
    CLC                         ; AB73
    ADC #$00                    ; AB74
    STA $00                     ; AB76
    LDA #$02                    ; AB78
    ADC #$0C                    ; AB7A
    STA $01                     ; AB7C
    LDY #$00                    ; AB7E
    LDA #$02                    ; AB80
    STA ($00),Y                 ; AB82
    LDA #$1F                    ; AB84
    STA PlayerCol               ; AB86
    LDA #$F8                    ; AB89
    STA EVTXPosiL,X             ; AB8B
    LDA #$00                    ; AB8E
    STA ObjXHi,X                ; AB90
B1C1_AB93:
    LDA #$00                    ; AB93
    STA PlayerStepCount         ; AB95
    STA PlayerStepFlag          ; AB98
    LDA PlayerRow               ; AB9B
    STA DrawCellRow             ; AB9E
    DEC DrawCellRow             ; ABA1
    LDA PlayerCol               ; ABA4
    STA DrawCellCol             ; ABA7
    DEC DrawCellCol             ; ABAA
    DEC PlayerCol               ; ABAD
    STA PlayerTestCol           ; ABB0
    LDA #$02                    ; ABB3
    STA PlayerDir               ; ABB5
    RTS                         ; ABB8
StepPlayerRight:
; player column + 1, direction 1; at cells ($1E, $0A) and ($1E, $17) wraps to column 3
    LDA PlayerRow               ; ABB9
    CMP #$0A                    ; ABBC
    BNE B1C1_ABF4               ; ABBE
    LDA PlayerCol               ; ABC0
    CMP #$1E                    ; ABC3
    BNE B1C1_ABF4               ; ABC5
    LDA #$02                    ; ABC7
    STA $03                     ; ABC9
    LDA #$46                    ; ABCB
    STA $02                     ; ABCD
    JSR QueueMazeBlock          ; ABCF
    LDA #$23                    ; ABD2
    CLC                         ; ABD4
    ADC #$00                    ; ABD5
    STA $00                     ; ABD7
    LDA #$01                    ; ABD9
    ADC #$0C                    ; ABDB
    STA $01                     ; ABDD
    LDY #$00                    ; ABDF
    LDA #$02                    ; ABE1
    STA ($00),Y                 ; ABE3
    LDA #$03                    ; ABE5
    STA PlayerCol               ; ABE7
    LDA #$18                    ; ABEA
    STA EVTXPosiL,X             ; ABEC
    LDA #$00                    ; ABEF
    STA ObjXHi,X                ; ABF1
B1C1_ABF4:
    LDA PlayerRow               ; ABF4
    CMP #$17                    ; ABF7
    BNE B1C1_AC2F               ; ABF9
    LDA PlayerCol               ; ABFB
    CMP #$1E                    ; ABFE
    BNE B1C1_AC2F               ; AC00
    LDA #$05                    ; AC02
    STA $03                     ; AC04
    LDA #$86                    ; AC06
    STA $02                     ; AC08
    JSR QueueMazeBlock          ; AC0A
    LDA #$C3                    ; AC0D
    CLC                         ; AC0F
    ADC #$00                    ; AC10
    STA $00                     ; AC12
    LDA #$02                    ; AC14
    ADC #$0C                    ; AC16
    STA $01                     ; AC18
    LDY #$00                    ; AC1A
    LDA #$02                    ; AC1C
    STA ($00),Y                 ; AC1E
    LDA #$03                    ; AC20
    STA PlayerCol               ; AC22
    LDA #$18                    ; AC25
    STA EVTXPosiL,X             ; AC27
    LDA #$00                    ; AC2A
    STA ObjXHi,X                ; AC2C
B1C1_AC2F:
    LDA #$00                    ; AC2F
    STA PlayerStepCount         ; AC31
    STA PlayerStepFlag          ; AC34
    LDA PlayerRow               ; AC37
    STA DrawCellRow             ; AC3A
    DEC DrawCellRow             ; AC3D
    LDA PlayerCol               ; AC40
    STA DrawCellCol             ; AC43
    DEC DrawCellCol             ; AC46
    INC PlayerCol               ; AC49
    STA PlayerTestCol           ; AC4C
    LDA #$01                    ; AC4F
    STA PlayerDir               ; AC51
    RTS                         ; AC54
StepEnemy1Up:
; object at ($0590, $0591): row - 1, direction $0597 = 8
    LDA Enemy1Row               ; AC55
    CMP #$02                    ; AC58
    BNE B1C1_AC72               ; AC5A
    LDA Enemy1Col               ; AC5C
    CMP #$11                    ; AC5F
    BNE B1C1_AC72               ; AC61
    LDA #$1C                    ; AC63
    STA Enemy1Row               ; AC65
    LDA #$E0                    ; AC68
    STA EVTYPosiL,X             ; AC6A
    LDA #$00                    ; AC6D
    STA ObjYHi,X                ; AC6F
B1C1_AC72:
    LDA #$00                    ; AC72
    STA Enemy1StepCount         ; AC74
    DEC Enemy1Row               ; AC77
    LDA #$08                    ; AC7A
    STA Enemy1Dir               ; AC7C
    RTS                         ; AC7F
StepEnemy1Down:
; row $0591 + 1, direction 4
    LDA Enemy1Row               ; AC80
    CMP #$1C                    ; AC83
    BNE B1C1_AC9D               ; AC85
    LDA Enemy1Col               ; AC87
    CMP #$11                    ; AC8A
    BNE B1C1_AC9D               ; AC8C
    LDA #$02                    ; AC8E
    STA Enemy1Row               ; AC90
    LDA #$10                    ; AC93
    STA EVTYPosiL,X             ; AC95
    LDA #$00                    ; AC98
    STA ObjYHi,X                ; AC9A
B1C1_AC9D:
    LDA #$00                    ; AC9D
    STA Enemy1StepCount         ; AC9F
    INC Enemy1Row               ; ACA2
    LDA #$04                    ; ACA5
    STA Enemy1Dir               ; ACA7
    RTS                         ; ACAA
StepEnemy1Left:
; column $0590 - 1, direction 2
    LDA Enemy1Row               ; ACAB
    CMP #$0A                    ; ACAE
    BNE B1C1_ACC8               ; ACB0
    LDA Enemy1Col               ; ACB2
    CMP #$04                    ; ACB5
    BNE B1C1_ACC8               ; ACB7
    LDA #$1E                    ; ACB9
    STA Enemy1Col               ; ACBB
    LDA #$F0                    ; ACBE
    STA EVTXPosiL,X             ; ACC0
    LDA #$00                    ; ACC3
    STA ObjXHi,X                ; ACC5
B1C1_ACC8:
    LDA Enemy1Row               ; ACC8
    CMP #$17                    ; ACCB
    BNE B1C1_ACE5               ; ACCD
    LDA Enemy1Col               ; ACCF
    CMP #$04                    ; ACD2
    BNE B1C1_ACE5               ; ACD4
    LDA #$1E                    ; ACD6
    STA Enemy1Col               ; ACD8
    LDA #$F0                    ; ACDB
    STA EVTXPosiL,X             ; ACDD
    LDA #$00                    ; ACE0
    STA ObjXHi,X                ; ACE2
B1C1_ACE5:
    LDA #$00                    ; ACE5
    STA Enemy1StepCount         ; ACE7
    DEC Enemy1Col               ; ACEA
    LDA #$02                    ; ACED
    STA Enemy1Dir               ; ACEF
    RTS                         ; ACF2
StepEnemy1Right:
; column $0590 + 1, direction 1
    LDA Enemy1Row               ; ACF3
    CMP #$0A                    ; ACF6
    BNE B1C1_AD10               ; ACF8
    LDA Enemy1Col               ; ACFA
    CMP #$1E                    ; ACFD
    BNE B1C1_AD10               ; ACFF
    LDA #$04                    ; AD01
    STA Enemy1Col               ; AD03
    LDA #$20                    ; AD06
    STA EVTXPosiL,X             ; AD08
    LDA #$00                    ; AD0B
    STA ObjXHi,X                ; AD0D
B1C1_AD10:
    LDA Enemy1Row               ; AD10
    CMP #$17                    ; AD13
    BNE B1C1_AD2D               ; AD15
    LDA Enemy1Col               ; AD17
    CMP #$1E                    ; AD1A
    BNE B1C1_AD2D               ; AD1C
    LDA #$04                    ; AD1E
    STA Enemy1Col               ; AD20
    LDA #$20                    ; AD23
    STA EVTXPosiL,X             ; AD25
    LDA #$00                    ; AD28
    STA ObjXHi,X                ; AD2A
B1C1_AD2D:
    LDA #$00                    ; AD2D
    STA Enemy1StepCount         ; AD2F
    INC Enemy1Col               ; AD32
    LDA #$01                    ; AD35
    STA Enemy1Dir               ; AD37
    RTS                         ; AD3A
StepEnemy2Up:
; object at ($05A0, $05A1): row - 1, direction $059D = 8
    LDA Enemy2Row               ; AD3B
    CMP #$02                    ; AD3E
    BNE B1C1_AD58               ; AD40
    LDA Enemy2Col               ; AD42
    CMP #$11                    ; AD45
    BNE B1C1_AD58               ; AD47
    LDA #$1C                    ; AD49
    STA Enemy2Row               ; AD4B
    LDA #$E0                    ; AD4E
    STA EVTYPosiL,X             ; AD50
    LDA #$00                    ; AD53
    STA ObjYHi,X                ; AD55
B1C1_AD58:
    LDA #$00                    ; AD58
    STA Enemy2StepCount         ; AD5A
    DEC Enemy2Row               ; AD5D
    LDA #$08                    ; AD60
    STA Enemy2Dir               ; AD62
    RTS                         ; AD65
StepEnemy2Down:
; row $05A1 + 1, direction 4
    LDA Enemy2Row               ; AD66
    CMP #$1C                    ; AD69
    BNE B1C1_AD83               ; AD6B
    LDA Enemy2Col               ; AD6D
    CMP #$11                    ; AD70
    BNE B1C1_AD83               ; AD72
    LDA #$02                    ; AD74
    STA Enemy2Row               ; AD76
    LDA #$10                    ; AD79
    STA EVTYPosiL,X             ; AD7B
    LDA #$00                    ; AD7E
    STA ObjYHi,X                ; AD80
B1C1_AD83:
    LDA #$00                    ; AD83
    STA Enemy2StepCount         ; AD85
    INC Enemy2Row               ; AD88
    LDA #$04                    ; AD8B
    STA Enemy2Dir               ; AD8D
    RTS                         ; AD90
StepEnemy2Left:
; column $05A0 - 1, direction 2
    LDA Enemy2Row               ; AD91
    CMP #$0A                    ; AD94
    BNE B1C1_ADAE               ; AD96
    LDA Enemy2Col               ; AD98
    CMP #$04                    ; AD9B
    BNE B1C1_ADAE               ; AD9D
    LDA #$1E                    ; AD9F
    STA Enemy2Col               ; ADA1
    LDA #$F0                    ; ADA4
    STA EVTXPosiL,X             ; ADA6
    LDA #$00                    ; ADA9
    STA ObjXHi,X                ; ADAB
B1C1_ADAE:
    LDA Enemy2Row               ; ADAE
    CMP #$17                    ; ADB1
    BNE B1C1_ADCB               ; ADB3
    LDA Enemy2Col               ; ADB5
    CMP #$04                    ; ADB8
    BNE B1C1_ADCB               ; ADBA
    LDA #$1E                    ; ADBC
    STA Enemy2Col               ; ADBE
    LDA #$F0                    ; ADC1
    STA EVTXPosiL,X             ; ADC3
    LDA #$00                    ; ADC6
    STA ObjXHi,X                ; ADC8
B1C1_ADCB:
    LDA #$00                    ; ADCB
    STA Enemy2StepCount         ; ADCD
    DEC Enemy2Col               ; ADD0
    LDA #$02                    ; ADD3
    STA Enemy2Dir               ; ADD5
    RTS                         ; ADD8
StepEnemy2Right:
; column $05A0 + 1, direction 1
    LDA Enemy2Row               ; ADD9
    CMP #$0A                    ; ADDC
    BNE B1C1_ADF6               ; ADDE
    LDA Enemy2Col               ; ADE0
    CMP #$1E                    ; ADE3
    BNE B1C1_ADF6               ; ADE5
    LDA #$04                    ; ADE7
    STA Enemy2Col               ; ADE9
    LDA #$20                    ; ADEC
    STA EVTXPosiL,X             ; ADEE
    LDA #$00                    ; ADF1
    STA ObjXHi,X                ; ADF3
B1C1_ADF6:
    LDA Enemy2Row               ; ADF6
    CMP #$17                    ; ADF9
    BNE B1C1_AE13               ; ADFB
    LDA Enemy2Col               ; ADFD
    CMP #$1E                    ; AE00
    BNE B1C1_AE13               ; AE02
    LDA #$04                    ; AE04
    STA Enemy2Col               ; AE06
    LDA #$20                    ; AE09
    STA EVTXPosiL,X             ; AE0B
    LDA #$00                    ; AE0E
    STA ObjXHi,X                ; AE10
B1C1_AE13:
    LDA #$00                    ; AE13
    STA Enemy2StepCount         ; AE15
    INC Enemy2Col               ; AE18
    LDA #$01                    ; AE1B
    STA Enemy2Dir               ; AE1D
    RTS                         ; AE20
ContinuePlayerMove:
; while the step count $0580 is below a cell (JMP from the player handler): AdvanceDrawCell at step 2, then by direction $0588 (8, 4, 2, 1) $0580 + 1 and the motion part of that direction's move path ($A0A3/$A122/$A19C/$A20E)
    LDA PlayerStepCount         ; AE21
    CMP #$02                    ; AE24
    BNE B1C1_AE2B               ; AE26
    JSR AdvanceDrawCell         ; AE28
B1C1_AE2B:
    LDA PlayerDir               ; AE2B
    AND #$08                    ; AE2E
    BEQ B1C1_AE38               ; AE30
    INC PlayerStepCount         ; AE32
    JMP SetPlayerVelocityUp     ; AE35
B1C1_AE38:
    LDA PlayerDir               ; AE38
    AND #$04                    ; AE3B
    BEQ B1C1_AE45               ; AE3D
    INC PlayerStepCount         ; AE3F
    JMP SetPlayerVelocityDown   ; AE42
B1C1_AE45:
    LDA PlayerDir               ; AE45
    AND #$02                    ; AE48
    BEQ B1C1_AE52               ; AE4A
    INC PlayerStepCount         ; AE4C
    JMP SetPlayerVelocityLeft   ; AE4F
B1C1_AE52:
    LDA PlayerDir               ; AE52
    AND #$01                    ; AE55
    BEQ B1C1_AE5F               ; AE57
    INC PlayerStepCount         ; AE59
    JMP SetPlayerVelocityRight  ; AE5C
B1C1_AE5F:
    RTS                         ; AE5F
ContinueEnemy1Move:
; while enemy 1's step count $0596 is below 7: by direction $0597 (8, 4, 2, 1) $0596 + 1 and the motion part of that direction's path ($A351/$A39C/$A3DF/$A425)
    LDA Enemy1Dir               ; AE60
    AND #$08                    ; AE63
    BEQ B1C1_AE6D               ; AE65
    INC Enemy1StepCount         ; AE67
    JMP SetEnemy1VelocityUp     ; AE6A
B1C1_AE6D:
    LDA Enemy1Dir               ; AE6D
    AND #$04                    ; AE70
    BEQ B1C1_AE7A               ; AE72
    INC Enemy1StepCount         ; AE74
    JMP SetEnemy1VelocityDown   ; AE77
B1C1_AE7A:
    LDA Enemy1Dir               ; AE7A
    AND #$02                    ; AE7D
    BEQ B1C1_AE87               ; AE7F
    INC Enemy1StepCount         ; AE81
    JMP SetEnemy1VelocityLeft   ; AE84
B1C1_AE87:
    LDA Enemy1Dir               ; AE87
    AND #$01                    ; AE8A
    BEQ B1C1_AE94               ; AE8C
    INC Enemy1StepCount         ; AE8E
    JMP SetEnemy1VelocityRight  ; AE91
B1C1_AE94:
    RTS                         ; AE94
ContinueEnemy2Move:
; while enemy 2's step count $059C is below 7: by direction $059D (8, 4, 2, 1) $059C + 1 and the motion part of that direction's path ($A567/$A5B2/$A5F5/$A63B)
    LDA Enemy2Dir               ; AE95
    AND #$08                    ; AE98
    BEQ B1C1_AEA2               ; AE9A
    INC Enemy2StepCount         ; AE9C
    JMP SetEnemy2VelocityUp     ; AE9F
B1C1_AEA2:
    LDA Enemy2Dir               ; AEA2
    AND #$04                    ; AEA5
    BEQ B1C1_AEAF               ; AEA7
    INC Enemy2StepCount         ; AEA9
    JMP SetEnemy2VelocityDown   ; AEAC
B1C1_AEAF:
    LDA Enemy2Dir               ; AEAF
    AND #$02                    ; AEB2
    BEQ B1C1_AEBC               ; AEB4
    INC Enemy2StepCount         ; AEB6
    JMP SetEnemy2VelocityLeft   ; AEB9
B1C1_AEBC:
    LDA Enemy2Dir               ; AEBC
    AND #$01                    ; AEBF
    BEQ B1C1_AEC9               ; AEC1
    INC Enemy2StepCount         ; AEC3
    JMP SetEnemy2VelocityRight  ; AEC6
B1C1_AEC9:
    RTS                         ; AEC9
DispatchPlayerDirection:
; jumps by direction bits $0588 (8, 4, 2, 1) to the four player move paths at $A07E/$A100/$A17A/$A1EF
    LDA PlayerDir               ; AECA
    AND #$08                    ; AECD
    BEQ B1C1_AED4               ; AECF
    JMP TryPlayerMoveUp         ; AED1
B1C1_AED4:
    LDA PlayerDir               ; AED4
    AND #$04                    ; AED7
    BEQ B1C1_AEDE               ; AED9
    JMP TryPlayerMoveDown       ; AEDB
B1C1_AEDE:
    LDA PlayerDir               ; AEDE
    AND #$02                    ; AEE1
    BEQ B1C1_AEE8               ; AEE3
    JMP TryPlayerMoveLeft       ; AEE5
B1C1_AEE8:
    LDA PlayerDir               ; AEE8
    AND #$01                    ; AEEB
    BEQ B1C1_AEF2               ; AEED
    JMP TryPlayerMoveRight      ; AEEF
B1C1_AEF2:
    RTS                         ; AEF2
B1C1_AEF3:
    LDA #$01                    ; AEF3
    JSR AddEnemy1Direction      ; AEF5
    JMP B1C1_AF5A               ; AEF8
; data region $382EFB-$382EFB (unused): bank 1C1 $AEFB: a lone RTS after the JMP $AF5A at $AEF8; nothing jumps to $AEFB
    .byte $60
B1C1_AEFC:
    LDA PlayerRow               ; AEFC
    CMP #$0A                    ; AEFF
    BEQ B1C1_AF07               ; AF01
    CMP #$17                    ; AF03
    BNE B1C1_AF4D               ; AF05
B1C1_AF07:
    LDA PushDir                 ; AF07
    CMP #$02                    ; AF0A
    BNE B1C1_AF16               ; AF0C
    LDA #$02                    ; AF0E
    JSR AddEnemy1Direction      ; AF10
    JMP B1C1_AF5A               ; AF13
B1C1_AF16:
    CMP #$01                    ; AF16
    BNE B1C1_AF6E               ; AF18
    LDA #$01                    ; AF1A
    JSR AddEnemy1Direction      ; AF1C
    JMP B1C1_AF5A               ; AF1F
ListEnemy1Directions:
; default list 1, 2, 4, 8; GetEnemy1Delta, then AddEnemy1Direction for the directions towards the player
    LDA #$00                    ; AF22
    STA Enemy1DirIndex          ; AF24
    LDA #$01                    ; AF27
    STA Enemy1DirList+2         ; AF29
    LDA #$02                    ; AF2C
    STA Enemy1DirList+3         ; AF2E
    LDA #$04                    ; AF31
    STA Enemy1DirList+4         ; AF33
    LDA #$08                    ; AF36
    STA Enemy1DirList+5         ; AF38
    JSR GetEnemy1Delta          ; AF3B
    LDA Enemy1DistY             ; AF3E
    BEQ B1C1_AEFC               ; AF41
    LDA Enemy1DistX             ; AF43
    BEQ B1C1_AFC1               ; AF46
    CMP Enemy1DistY             ; AF48
    BCS B1C1_AFC1               ; AF4B
B1C1_AF4D:
    LDA PlayerCol               ; AF4D
    CMP Enemy1Col               ; AF50
    BCS B1C1_AEF3               ; AF53
    LDA #$02                    ; AF55
    JSR AddEnemy1Direction      ; AF57
B1C1_AF5A:
    LDA PlayerRow               ; AF5A
    CMP Enemy1Row               ; AF5D
    BCS B1C1_AF68               ; AF60
    LDA #$08                    ; AF62
    JSR AddEnemy1Direction      ; AF64
    RTS                         ; AF67
B1C1_AF68:
    LDA #$04                    ; AF68
    JSR AddEnemy1Direction      ; AF6A
    RTS                         ; AF6D
B1C1_AF6E:
    LDA PushDir                 ; AF6E
    BNE B1C1_AFA2               ; AF71
    JSR GetEnemy1Delta          ; AF73
    LDA Enemy1DistX             ; AF76
    CMP #$08                    ; AF79
    BCS B1C1_AFA2               ; AF7B
    LDA PlayerDir               ; AF7D
    CMP #$02                    ; AF80
    BNE B1C1_AF91               ; AF82
    LDA Enemy1SignX             ; AF84
    BNE B1C1_AFA2               ; AF87
    LDA #$01                    ; AF89
    JSR AddEnemy1Direction      ; AF8B
    JMP B1C1_AF5A               ; AF8E
B1C1_AF91:
    CMP #$01                    ; AF91
    BNE B1C1_AFA2               ; AF93
    LDA Enemy1SignX             ; AF95
    BEQ B1C1_AFA2               ; AF98
    LDA #$02                    ; AF9A
    JSR AddEnemy1Direction      ; AF9C
    JMP B1C1_AF5A               ; AF9F
B1C1_AFA2:
    LDY Enemy1DirIndex          ; AFA2
    LDA Enemy1DirList,Y         ; AFA5
    CMP PlayerDir               ; AFA8
    BEQ B1C1_AFB8               ; AFAB
    LDA PlayerCol               ; AFAD
    CMP #$04                    ; AFB0
    BEQ B1C1_AFB8               ; AFB2
    CMP #$1E                    ; AFB4
    BNE B1C1_AF4D               ; AFB6
B1C1_AFB8:
    LDA PlayerDir               ; AFB8
    JSR AddEnemy1Direction      ; AFBB
    JMP B1C1_AF5A               ; AFBE
B1C1_AFC1:
    LDA PlayerCol               ; AFC1
    CMP #$11                    ; AFC4
    BNE B1C1_B039               ; AFC6
    LDA PushDir                 ; AFC8
    CMP #$08                    ; AFCB
    BNE B1C1_AFD7               ; AFCD
    LDA #$08                    ; AFCF
    JSR AddEnemy1Direction      ; AFD1
    JMP B1C1_B046               ; AFD4
B1C1_AFD7:
    CMP #$04                    ; AFD7
    BNE B1C1_AFE3               ; AFD9
    LDA #$04                    ; AFDB
    JSR AddEnemy1Direction      ; AFDD
    JMP B1C1_B046               ; AFE0
B1C1_AFE3:
    LDA PushDir                 ; AFE3
    BNE B1C1_B017               ; AFE6
    JSR GetEnemy1Delta          ; AFE8
    LDA Enemy1DistY             ; AFEB
    CMP #$08                    ; AFEE
    BCS B1C1_B017               ; AFF0
    LDA PlayerDir               ; AFF2
    CMP #$08                    ; AFF5
    BNE B1C1_B006               ; AFF7
    LDA Enemy1SignY             ; AFF9
    BNE B1C1_B017               ; AFFC
    LDA #$04                    ; AFFE
    JSR AddEnemy1Direction      ; B000
    JMP B1C1_B046               ; B003
B1C1_B006:
    CMP #$04                    ; B006
    BNE B1C1_B017               ; B008
    LDA Enemy1SignY             ; B00A
    BEQ B1C1_B017               ; B00D
    LDA #$08                    ; B00F
    JSR AddEnemy1Direction      ; B011
    JMP B1C1_B046               ; B014
B1C1_B017:
    LDY Enemy1DirIndex          ; B017
    LDA Enemy1DirList,Y         ; B01A
    CMP PlayerDir               ; B01D
    BEQ B1C1_B030               ; B020
    LDA PlayerRow               ; B022
    CMP #$02                    ; B025
    BEQ B1C1_B030               ; B027
    LDA PlayerRow               ; B029
    CMP #$1C                    ; B02C
    BNE B1C1_B039               ; B02E
B1C1_B030:
    LDA PlayerDir               ; B030
    JSR AddEnemy1Direction      ; B033
    JMP B1C1_B046               ; B036
B1C1_B039:
    LDA PlayerRow               ; B039
    CMP Enemy1Row               ; B03C
    BCS B1C1_B05A               ; B03F
    LDA #$08                    ; B041
    JSR AddEnemy1Direction      ; B043
B1C1_B046:
    LDA PlayerCol               ; B046
    CMP Enemy1Col               ; B049
    BCS B1C1_B054               ; B04C
    LDA #$02                    ; B04E
    JSR AddEnemy1Direction      ; B050
    RTS                         ; B053
B1C1_B054:
    LDA #$01                    ; B054
    JSR AddEnemy1Direction      ; B056
    RTS                         ; B059
B1C1_B05A:
    LDA #$04                    ; B05A
    JSR AddEnemy1Direction      ; B05C
    JMP B1C1_B046               ; B05F
; data region $383062-$383062 (unused): bank 1C1 $B062: a lone RTS after the JMP $B046 at $B05F; nothing jumps to $B062
    .byte $60
GetEnemy1Delta:
; |player - ($0590, $0591)| into $0598/$0599, signs in $05D2/$05D3
    LDA PlayerCol               ; B063
    CMP Enemy1Col               ; B066
    BCS B1C1_B07D               ; B069
    LDA Enemy1Col               ; B06B
    SEC                         ; B06E
    SBC PlayerCol               ; B06F
    STA Enemy1DistX             ; B072
    LDA #$01                    ; B075
    STA Enemy1SignX             ; B077
    JMP B1C1_B08C               ; B07A
B1C1_B07D:
    LDA PlayerCol               ; B07D
    SEC                         ; B080
    SBC Enemy1Col               ; B081
    STA Enemy1DistX             ; B084
    LDA #$00                    ; B087
    STA Enemy1SignX             ; B089
B1C1_B08C:
    LDA PlayerRow               ; B08C
    CMP Enemy1Row               ; B08F
    BCS B1C1_B0A4               ; B092
    LDA Enemy1Row               ; B094
    SEC                         ; B097
    SBC PlayerRow               ; B098
    STA Enemy1DistY             ; B09B
    LDA #$01                    ; B09E
    STA Enemy1SignY             ; B0A0
    RTS                         ; B0A3
B1C1_B0A4:
    LDA PlayerRow               ; B0A4
    SEC                         ; B0A7
    SBC Enemy1Row               ; B0A8
    STA Enemy1DistY             ; B0AB
    LDA #$00                    ; B0AE
    STA Enemy1SignY             ; B0B0
    RTS                         ; B0B3
TryNextEnemy1Direction:
; next entry of the direction list $05E2 (index $059A + 1): jumps to the cell test path for 8 ($A329), 4 ($A36E), 2 ($A3B4) or 1 ($A3FA), any other value to $A329; a blocked path jumps back here
    LDY Enemy1DirIndex          ; B0B4
    INC Enemy1DirIndex          ; B0B7
    LDA Enemy1DirList,Y         ; B0BA
    CMP #$08                    ; B0BD
    BNE B1C1_B0C4               ; B0BF
    JMP TryEnemy1MoveUp         ; B0C1
B1C1_B0C4:
    CMP #$04                    ; B0C4
    BNE B1C1_B0CB               ; B0C6
    JMP TryEnemy1MoveDown       ; B0C8
B1C1_B0CB:
    CMP #$02                    ; B0CB
    BNE B1C1_B0D2               ; B0CD
    JMP TryEnemy1MoveLeft       ; B0CF
B1C1_B0D2:
    CMP #$01                    ; B0D2
    BNE B1C1_B0D9               ; B0D4
    JMP TryEnemy1MoveRight      ; B0D6
B1C1_B0D9:
    JMP TryEnemy1MoveUp         ; B0D9
TryNextEnemy2Direction:
; next entry of the direction list $05EC (index $05A2 + 1): jumps to the cell test path for 8 ($A53F), 4 ($A584), 2 ($A5CA) or 1 ($A610), any other value to $A53F; a blocked path jumps back here
    LDY Enemy2DirIndex          ; B0DC
    INC Enemy2DirIndex          ; B0DF
    LDA Enemy2DirList,Y         ; B0E2
    CMP #$08                    ; B0E5
    BNE B1C1_B0EC               ; B0E7
    JMP TryEnemy2MoveUp         ; B0E9
B1C1_B0EC:
    CMP #$04                    ; B0EC
    BNE B1C1_B0F3               ; B0EE
    JMP TryEnemy2MoveDown       ; B0F0
B1C1_B0F3:
    CMP #$02                    ; B0F3
    BNE B1C1_B0FA               ; B0F5
    JMP TryEnemy2MoveLeft       ; B0F7
B1C1_B0FA:
    CMP #$01                    ; B0FA
    BNE B1C1_B101               ; B0FC
    JMP TryEnemy2MoveRight      ; B0FE
B1C1_B101:
    JMP TryEnemy2MoveUp         ; B101
CheckPlayerContacts:
; player hit (bit 6 of $09E0) by a hit-class-3 object at Y $40 (moving down) / $90 (up) or a class-4 object at X $B8 (left) / $68 (right): that object's $0AD0 = 1 and $059B = the direction; class 5: $05B8 = 2, $05D8 = 1
    LDA PushDir                 ; B104
    BNE B1C1_B151               ; B107
    LDA ObjHitBy,X              ; B109
    AND #$40                    ; B10C
    BEQ B1C1_B151               ; B10E
    LDA ObjHitBy,X              ; B110
    AND #$3F                    ; B113
    TAY                         ; B115
    LDA ObjHitClass,Y           ; B116
    AND #$0F                    ; B119
    CMP #$03                    ; B11B
    BNE B1C1_B152               ; B11D
    LDA PlayerDir               ; B11F
    CMP #$04                    ; B122
    BNE B1C1_B138               ; B124
    LDA EVTYPosiL,Y             ; B126
    CMP #$40                    ; B129
    BNE B1C1_B151               ; B12B
    LDA #$01                    ; B12D
    STA ObjInitByte15,Y         ; B12F
    LDA #$04                    ; B132
    STA PushDir                 ; B134
    RTS                         ; B137
B1C1_B138:
    LDA PlayerDir               ; B138
    CMP #$08                    ; B13B
    BNE B1C1_B151               ; B13D
    LDA EVTYPosiL,Y             ; B13F
    CMP #$90                    ; B142
    BNE B1C1_B151               ; B144
    LDA #$01                    ; B146
    STA ObjInitByte15,Y         ; B148
    LDA #$08                    ; B14B
    STA PushDir                 ; B14D
    RTS                         ; B150
B1C1_B151:
    RTS                         ; B151
B1C1_B152:
    CMP #$04                    ; B152
    BNE B1C1_B181               ; B154
    LDA PlayerDir               ; B156
    CMP #$02                    ; B159
    BNE B1C1_B16F               ; B15B
    LDA EVTXPosiL,Y             ; B15D
    CMP #$B8                    ; B160
    BNE B1C1_B151               ; B162
    LDA #$01                    ; B164
    STA ObjInitByte15,Y         ; B166
    LDA #$02                    ; B169
    STA PushDir                 ; B16B
    RTS                         ; B16E
B1C1_B16F:
    LDA EVTXPosiL,Y             ; B16F
    CMP #$68                    ; B172
    BNE B1C1_B151               ; B174
    LDA #$01                    ; B176
    STA ObjInitByte15,Y         ; B178
    LDA #$01                    ; B17B
    STA PushDir                 ; B17D
    RTS                         ; B180
B1C1_B181:
    CMP #$05                    ; B181
    BNE B1C1_B151               ; B183
    LDA $5100                   ; B185
    LDA #$02                    ; B188
    STA RoundEndState           ; B18A
    LDA #$01                    ; B18D
    STA CaughtFlag              ; B18F
    LDA EraserTimer             ; B192
    CMP #$30                    ; B195
    BCC B1C1_B19E               ; B197
    LDA #$00                    ; B199
    STA EraserTimer             ; B19B
B1C1_B19E:
    RTS                         ; B19E
B1C1_B19F:
    LDA #$01                    ; B19F
    JSR AddEnemy2Direction      ; B1A1
    JMP B1C1_B205               ; B1A4
B1C1_B1A7:
    LDA PlayerRow               ; B1A7
    CMP #$0A                    ; B1AA
    BEQ B1C1_B1B2               ; B1AC
    CMP #$17                    ; B1AE
    BNE B1C1_B1F8               ; B1B0
B1C1_B1B2:
    LDA PushDir                 ; B1B2
    CMP #$02                    ; B1B5
    BNE B1C1_B1C1               ; B1B7
    LDA #$02                    ; B1B9
    JSR AddEnemy2Direction      ; B1BB
    JMP B1C1_B205               ; B1BE
B1C1_B1C1:
    CMP #$01                    ; B1C1
    BNE B1C1_B219               ; B1C3
    LDA #$01                    ; B1C5
    JSR AddEnemy2Direction      ; B1C7
    JMP B1C1_B205               ; B1CA
ListEnemy2Directions:
; default list 4, 8, 1, 2; GetEnemy2Delta, then AddEnemy2Direction for the directions towards the player
    LDA #$00                    ; B1CD
    STA Enemy2DirIndex          ; B1CF
    LDA #$04                    ; B1D2
    STA Enemy2DirList+2         ; B1D4
    LDA #$08                    ; B1D7
    STA Enemy2DirList+3         ; B1D9
    LDA #$01                    ; B1DC
    STA Enemy2DirList+4         ; B1DE
    LDA #$02                    ; B1E1
    STA Enemy2DirList+5         ; B1E3
    JSR GetEnemy2Delta          ; B1E6
    LDA Enemy2DistY             ; B1E9
    BEQ B1C1_B1A7               ; B1EC
    LDA Enemy2DistX             ; B1EE
    BEQ B1C1_B26C               ; B1F1
    CMP Enemy2DistY             ; B1F3
    BCC B1C1_B26C               ; B1F6
B1C1_B1F8:
    LDA PlayerCol               ; B1F8
    CMP Enemy2Col               ; B1FB
    BCS B1C1_B19F               ; B1FE
    LDA #$02                    ; B200
    JSR AddEnemy2Direction      ; B202
B1C1_B205:
    LDA PlayerRow               ; B205
    CMP Enemy2Row               ; B208
    BCS B1C1_B213               ; B20B
    LDA #$08                    ; B20D
    JSR AddEnemy2Direction      ; B20F
    RTS                         ; B212
B1C1_B213:
    LDA #$04                    ; B213
    JSR AddEnemy2Direction      ; B215
    RTS                         ; B218
B1C1_B219:
    LDA PushDir                 ; B219
    BNE B1C1_B24D               ; B21C
    JSR GetEnemy2Delta          ; B21E
    LDA Enemy2DistX             ; B221
    CMP #$08                    ; B224
    BCS B1C1_B24D               ; B226
    LDA PlayerDir               ; B228
    CMP #$02                    ; B22B
    BNE B1C1_B23C               ; B22D
    LDA Enemy2SignX             ; B22F
    BNE B1C1_B24D               ; B232
    LDA #$01                    ; B234
    JSR AddEnemy2Direction      ; B236
    JMP B1C1_B205               ; B239
B1C1_B23C:
    CMP #$01                    ; B23C
    BNE B1C1_B24D               ; B23E
    LDA Enemy2SignX             ; B240
    BEQ B1C1_B24D               ; B243
    LDA #$02                    ; B245
    JSR AddEnemy2Direction      ; B247
    JMP B1C1_B205               ; B24A
B1C1_B24D:
    LDY Enemy2DirIndex          ; B24D
    LDA Enemy2DirList,Y         ; B250
    CMP PlayerDir               ; B253
    BEQ B1C1_B263               ; B256
    LDA PlayerCol               ; B258
    CMP #$04                    ; B25B
    BEQ B1C1_B263               ; B25D
    CMP #$1E                    ; B25F
    BNE B1C1_B1F8               ; B261
B1C1_B263:
    LDA PlayerDir               ; B263
    JSR AddEnemy2Direction      ; B266
    JMP B1C1_B205               ; B269
B1C1_B26C:
    LDA PlayerCol               ; B26C
    CMP #$11                    ; B26F
    BNE B1C1_B2E4               ; B271
    LDA PushDir                 ; B273
    CMP #$08                    ; B276
    BNE B1C1_B282               ; B278
    LDA #$08                    ; B27A
    JSR AddEnemy2Direction      ; B27C
    JMP B1C1_B2F1               ; B27F
B1C1_B282:
    CMP #$04                    ; B282
    BNE B1C1_B28E               ; B284
    LDA #$04                    ; B286
    JSR AddEnemy2Direction      ; B288
    JMP B1C1_B2F1               ; B28B
B1C1_B28E:
    LDA PushDir                 ; B28E
    BNE B1C1_B2C2               ; B291
    JSR GetEnemy2Delta          ; B293
    LDA Enemy2DistY             ; B296
    CMP #$08                    ; B299
    BCS B1C1_B2C2               ; B29B
    LDA PlayerDir               ; B29D
    CMP #$08                    ; B2A0
    BNE B1C1_B2B1               ; B2A2
    LDA Enemy2SignY             ; B2A4
    BNE B1C1_B2C2               ; B2A7
    LDA #$04                    ; B2A9
    JSR AddEnemy2Direction      ; B2AB
    JMP B1C1_B2F1               ; B2AE
B1C1_B2B1:
    CMP #$04                    ; B2B1
    BNE B1C1_B2C2               ; B2B3
    LDA Enemy2SignY             ; B2B5
    BEQ B1C1_B2C2               ; B2B8
    LDA #$08                    ; B2BA
    JSR AddEnemy2Direction      ; B2BC
    JMP B1C1_B2F1               ; B2BF
B1C1_B2C2:
    LDY Enemy2DirIndex          ; B2C2
    LDA Enemy2DirList,Y         ; B2C5
    CMP PlayerDir               ; B2C8
    BEQ B1C1_B2DB               ; B2CB
    LDA PlayerRow               ; B2CD
    CMP #$02                    ; B2D0
    BEQ B1C1_B2DB               ; B2D2
    LDA PlayerRow               ; B2D4
    CMP #$1C                    ; B2D7
    BNE B1C1_B2E4               ; B2D9
B1C1_B2DB:
    LDA PlayerDir               ; B2DB
    JSR AddEnemy2Direction      ; B2DE
    JMP B1C1_B2F1               ; B2E1
B1C1_B2E4:
    LDA PlayerRow               ; B2E4
    CMP Enemy2Row               ; B2E7
    BCS B1C1_B305               ; B2EA
    LDA #$08                    ; B2EC
    JSR AddEnemy2Direction      ; B2EE
B1C1_B2F1:
    LDA PlayerCol               ; B2F1
    CMP Enemy2Col               ; B2F4
    BCS B1C1_B2FF               ; B2F7
    LDA #$02                    ; B2F9
    JSR AddEnemy2Direction      ; B2FB
    RTS                         ; B2FE
B1C1_B2FF:
    LDA #$01                    ; B2FF
    JSR AddEnemy2Direction      ; B301
    RTS                         ; B304
B1C1_B305:
    LDA #$04                    ; B305
    JSR AddEnemy2Direction      ; B307
    JMP B1C1_B2F1               ; B30A
; data region $38330D-$38330D (unused): bank 1C1 $B30D: a lone RTS after the JMP $B2F1 at $B30A; nothing jumps to $B30D
    .byte $60
GetEnemy2Delta:
; |player - ($05A0, $05A1)| into $059E/$059F, signs in $05D4/$05D5
    LDA PlayerCol               ; B30E
    CMP Enemy2Col               ; B311
    BCS B1C1_B328               ; B314
    LDA Enemy2Col               ; B316
    SEC                         ; B319
    SBC PlayerCol               ; B31A
    STA Enemy2DistX             ; B31D
    LDA #$01                    ; B320
    STA Enemy2SignX             ; B322
    JMP B1C1_B337               ; B325
B1C1_B328:
    LDA PlayerCol               ; B328
    SEC                         ; B32B
    SBC Enemy2Col               ; B32C
    STA Enemy2DistX             ; B32F
    LDA #$00                    ; B332
    STA Enemy2SignX             ; B334
B1C1_B337:
    LDA PlayerRow               ; B337
    CMP Enemy2Row               ; B33A
    BCS B1C1_B34F               ; B33D
    LDA Enemy2Row               ; B33F
    SEC                         ; B342
    SBC PlayerRow               ; B343
    STA Enemy2DistY             ; B346
    LDA #$01                    ; B349
    STA Enemy2SignY             ; B34B
    RTS                         ; B34E
B1C1_B34F:
    LDA PlayerRow               ; B34F
    SEC                         ; B352
    SBC Enemy2Row               ; B353
    STA Enemy2DistY             ; B356
    LDA #$00                    ; B359
    STA Enemy2SignY             ; B35B
    RTS                         ; B35E
PlaceEraserObject:
; one of five start records (RandomNext, table $B3D6, 16 bytes each): object X position, direction $05A6 and $0AD0,X, cell pointers $05A7-$05B7
    JSR RandomNext              ; B35F
    LDA RandomSeed              ; B362
    AND #$0F                    ; B364
    CMP #$05                    ; B366
    BCS PlaceEraserObject       ; B368
    ASL A                       ; B36A
    ASL A                       ; B36B
    ASL A                       ; B36C
    ASL A                       ; B36D
    TAY                         ; B36E
    LDA B1C1_B3D6,Y             ; B36F
    STA EVTXPosiL,X             ; B372
    LDA B1C1_B3D7,Y             ; B375
    STA EVTYPosiL,X             ; B378
    LDA B1C1_B3D8,Y             ; B37B
    STA EraserDirA              ; B37E
    STA ObjInitByte15,X         ; B381
    LDA B1C1_B3D9,Y             ; B384
    STA EraserStepsA            ; B387
    STA EraserStepsLeft         ; B38A
    LDA B1C1_B3DA,Y             ; B38D
    STA EraserDirB              ; B390
    LDA B1C1_B3DB,Y             ; B393
    STA EraserStepsB            ; B396
    LDA B1C1_B3DC,Y             ; B399
    STA EraserTilePosA+1        ; B39C
    STA EraserTilePos+1         ; B39F
    LDA B1C1_B3DD,Y             ; B3A2
    STA EraserTilePosA          ; B3A5
    STA EraserTilePos           ; B3A8
    LDA B1C1_B3DE,Y             ; B3AB
    STA EraserTilePosB+1        ; B3AE
    LDA B1C1_B3DF,Y             ; B3B1
    STA EraserTilePosB          ; B3B4
    LDA B1C1_B3E0,Y             ; B3B7
    STA EraserCellPosA+1        ; B3BA
    STA EraserCellPos+1         ; B3BD
    LDA B1C1_B3E1,Y             ; B3C0
    STA EraserCellPosA          ; B3C3
    STA EraserCellPos           ; B3C6
    LDA B1C1_B3E2,Y             ; B3C9
    STA EraserCellPosB+1        ; B3CC
    LDA B1C1_B3E3,Y             ; B3CF
    STA EraserCellPosB          ; B3D2
    RTS                         ; B3D5
B1C1_B3D6:
; data region $3833D6-$3833D6 (table): bank 1C1 $B3D6: byte 0 ($48) of start record 0 of the five 16-byte start records read by LDA $B3D6,Y at $B36F in PlaceEraserObject with Y = 16 x (RandomNext AND $0F, retried until below 5 at $B366), so 0 for record 0; the next line holds the record's bytes 1-13. No recording drew record 0 (its bytes 1-13 have no read flag): the byte's read flag is the dummy read after the RTS at $B3D5
    .byte $48
B1C1_B3D7:
; data region $3833D7-$3833E3 (table): bank 1C1: start record 0 of PlaceEraserObject ($B35F): RandomNext & $0F, retried until below 5 (CMP #$05 at $B366), times 16 = Y; bytes +0..+$0D read at $B36F-$B3CF (LDA $B3D6,Y .. $B3E3,Y): X/Y position, direction, cell pointers
    .byte $18
B1C1_B3D8:
    .byte $01
B1C1_B3D9:
    .byte $F0
B1C1_B3DA:
    .byte $02
B1C1_B3DB:
    .byte $F0
B1C1_B3DC:
    .byte $00
B1C1_B3DD:
    .byte $90
B1C1_B3DE:
    .byte $00
B1C1_B3DF:
    .byte $AC
B1C1_B3E0:
    .byte $00
B1C1_B3E1:
    .byte $68
B1C1_B3E2:
    .byte $00
B1C1_B3E3:
    .byte $77
; data region $3833E4-$3833E5 (unused): bank 1C1 $B3E4-$B3E5: bytes +$0E/+$0F of start record 0 of PlaceEraserObject ($B35F); the routine reads only +0..+$0D of each 16-byte record (LDA $B3D6,Y .. $B3E3,Y at $B36F-$B3CF)
    .byte $00,$00
; data region $3833E6-$3833F3 (table): bank 1C1: start record 1 of PlaceEraserObject ($B35F, index 0-4 from CMP #$05 at $B366, 16 bytes each, bytes +0..+$0D read at $B36F-$B3CF)
    .byte $E8,$18,$04,$C0,$08,$C0,$00,$F8,$03,$B8,$00,$7C,$01,$FC
; data region $3833F4-$3833F5 (unused): bank 1C1 $B3F4-$B3F5: bytes +$0E/+$0F of start record 1 of PlaceEraserObject, never read (see $3833E4)
    .byte $00,$00,$28,$18,$04,$60,$08,$60,$00,$88,$01,$C8,$00,$44,$01,$04
; data region $383404-$383405 (unused): bank 1C1 $B404-$B405: bytes +$0E/+$0F of start record 2 of PlaceEraserObject, never read (see $3833E4)
    .byte $00,$00
; data region $383406-$383413 (table): bank 1C1: start record 3 of PlaceEraserObject ($B35F, index 0-4 from CMP #$05 at $B366, 16 bytes each, bytes +0..+$0D read at $B36F-$B3CF)
    .byte $48,$18,$01,$F0,$02,$F0,$00,$90,$00,$AC,$00,$68,$00,$77
; data region $383414-$383415 (unused): bank 1C1 $B414-$B415: bytes +$0E/+$0F of start record 3 of PlaceEraserObject, never read (see $3833E4)
    .byte $00,$00,$E8,$18,$04,$C0,$08,$C0,$00,$F8,$03,$B8,$00,$7C,$01,$FC
; data region $383424-$383425 (unused): bank 1C1 $B424-$B425: bytes +$0E/+$0F of start record 4 of PlaceEraserObject, never read (see $3833E4)
    .byte $00,$00
; data region $383426-$383435 (unused): bank 1C1 $B426-$B435: a sixth 16-byte start record (index 5, the same bytes as records 0 and 3) after the five PlaceEraserObject uses; the index is RandomNext & $0F retried until below 5 (CMP #$05 at $B366), so record 5 is never read
    .byte $48,$18,$01,$F0,$02,$F0,$00,$90,$00,$AC,$00,$68,$00,$77,$00,$00
DrawMazeBlock:
; the $0954 2 x 2 block at maze cell ($0589, $058A): row address from table $B468 plus column * 2
    LDA DrawCellRow             ; B436
    ASL A                       ; B439
    TAY                         ; B43A
    LDA B1C1_B468,Y             ; B43B
    STA $03                     ; B43E
    LDA B1C1_B469,Y             ; B440
    STA $02                     ; B443
    LDA DrawCellCol             ; B445
    ASL A                       ; B448
    CLC                         ; B449
    ADC $02                     ; B44A
    STA $02                     ; B44C
    LDA $03                     ; B44E
    ADC #$00                    ; B450
    STA $03                     ; B452
    LDA #$54                    ; B454
    STA $04                     ; B456
    LDA #$09                    ; B458
    STA $05                     ; B45A
    LDA #$02                    ; B45C
    STA $06                     ; B45E
    LDA #$02                    ; B460
    STA $07                     ; B462
    JSR QueueScreenBlockX2      ; B464
    RTS                         ; B467
B1C1_B468:
; data region $383468-$383469 (unused): bank 1C1 $B468-$B469: entry 0 ($0000) of the 32-entry row address table $B468 (big-endian words, row * $40: the screen offset of maze rows 0-31), read by DrawMazeBlock (LDA $B468,Y / $B469,Y at $B43B/$B440, Y = 2 * DrawCellRow; no other operand, data word or immediate pair in banks 1C0-1C7 reaches the table). DrawMazeBlock runs at $AA6C with DrawCellRow = $1B, at $AACF with 1, and from AdvanceDrawCell $B8E0 with the top row of the player's 2 x 2 block, the new PlayerRow - 1 (each StepPlayer* path stores PlayerRow - 1 before it moves, AdvanceDrawCell adds the step). PlayerRow stays 2-$1C: a step needs both cells ahead open (TryPlayerMove* $A07E-$A20B), and in the maze grid copied from $C001 (LoadMazeGrid $BD6E) rows 0, 1, $1C and $1D are open only at columns $10/$11, so the player is on row 2 or $1C only at column $11, where the next step up or down takes the tunnel wrap (StepPlayerUp $AA54: row 2 to $1D, then $1C; StepPlayerDown $AAB7: row $1C to 1, then 2); walls never open in those rows (grid writes: 2 into open cells at $B6AA and into the six tunnel cells, 1 by ErasePaintedCell $B55D into a painted cell and its neighbour in the same row along the eraser's legs, rows 2-$F of the records at $B3D6); ApplyPushStep $B793 moves PlayerRow without a wall test, but only after contact with a class 3 roller, which runs between Y $40 and $90 (rows 8-$12, handlers $A6A0/$A6DD). So Y is 2-$36 and entry 0 is never read: $B468 is flagged in the recordings only by the discarded read after the RTS at $B467, $B469 not at all. A 13,300-frame trace of play that used both tunnels and a push gave DrawCellRow 1-$1B at $B436 and PlayerRow 2-$1C at $AA54/$AAB7
    .byte $00
B1C1_B469:
    .byte $00,$00,$40,$00,$80,$00,$C0,$01,$00,$01,$40,$01,$80,$01,$C0,$02
    .byte $00,$02,$40,$02,$80,$02,$C0,$03,$00,$03,$40,$03,$80,$03,$C0,$04
    .byte $00,$04,$40,$04,$80,$04,$C0,$05,$00,$05,$40,$05,$80,$05,$C0,$06
    .byte $00,$06,$40,$06,$80,$06,$C0
; data region $3834A0-$3834A7 (unused): bank 1C1 $B4A0-$B4A7: entries 28-31 ($0700, $0740, $0780, $07C0) of the 32-entry row address table $B468 of DrawMazeBlock (LDA $B468,Y / $B469,Y at $B43B/$B440, Y = 2 * DrawCellRow). DrawCellRow is at most $1B (see $383468: the top row of the player's block, PlayerRow - 1 with PlayerRow 2-$1C, or the constant $1B at $AA62), so the last entry read is 27 at $B49E/$B49F; rows 28-29 are the bottom tunnel rows, which are never the top row of the block, and rows 30-31 are past the 30-row maze. No other operand in banks 1C0-1C7 reaches these bytes and no recording reads them
    .byte $07,$00,$07,$40,$07,$80,$07,$C0
StepEraserObject:
; when the low nibble of $05AA is 1: ErasePaintedCell, then moves its cell pointers $05AC/$05AD (by $40) and $05B6/$05B7 (by $20) one cell in direction $0AD0,X (8 up, 4 down, 2 left, 1 right)
    LDA EraserStepsLeft         ; B4A8
    AND #$0F                    ; B4AB
    CMP #$01                    ; B4AD
    BNE B1C1_B4DE               ; B4AF
    JSR ErasePaintedCell        ; B4B1
    LDA ObjInitByte15,X         ; B4B4
    AND #$08                    ; B4B7
    BEQ B1C1_B4DF               ; B4B9
    LDA EraserTilePos           ; B4BB
    SEC                         ; B4BE
    SBC #$40                    ; B4BF
    STA EraserTilePos           ; B4C1
    LDA EraserTilePos+1         ; B4C4
    SBC #$00                    ; B4C7
    STA EraserTilePos+1         ; B4C9
    LDA EraserCellPos           ; B4CC
    SEC                         ; B4CF
    SBC #$20                    ; B4D0
    STA EraserCellPos           ; B4D2
    LDA EraserCellPos+1         ; B4D5
    SBC #$00                    ; B4D8
    STA EraserCellPos+1         ; B4DA
    RTS                         ; B4DD
B1C1_B4DE:
    RTS                         ; B4DE
B1C1_B4DF:
    LDA ObjInitByte15,X         ; B4DF
    AND #$04                    ; B4E2
    BEQ B1C1_B509               ; B4E4
    LDA EraserTilePos           ; B4E6
    CLC                         ; B4E9
    ADC #$40                    ; B4EA
    STA EraserTilePos           ; B4EC
    LDA EraserTilePos+1         ; B4EF
    ADC #$00                    ; B4F2
    STA EraserTilePos+1         ; B4F4
    LDA EraserCellPos           ; B4F7
    CLC                         ; B4FA
    ADC #$20                    ; B4FB
    STA EraserCellPos           ; B4FD
    LDA EraserCellPos+1         ; B500
    ADC #$00                    ; B503
    STA EraserCellPos+1         ; B505
    RTS                         ; B508
B1C1_B509:
    LDA ObjInitByte15,X         ; B509
    AND #$02                    ; B50C
    BEQ B1C1_B533               ; B50E
    LDA EraserTilePos           ; B510
    SEC                         ; B513
    SBC #$02                    ; B514
    STA EraserTilePos           ; B516
    LDA EraserTilePos+1         ; B519
    SBC #$00                    ; B51C
    STA EraserTilePos+1         ; B51E
    LDA EraserCellPos           ; B521
    SEC                         ; B524
    SBC #$01                    ; B525
    STA EraserCellPos           ; B527
    LDA EraserCellPos+1         ; B52A
    SBC #$00                    ; B52D
    STA EraserCellPos+1         ; B52F
    RTS                         ; B532
B1C1_B533:
    LDA ObjInitByte15,X         ; B533
    AND #$01                    ; B536
    BEQ B1C1_B4DE               ; B538
    LDA EraserTilePos           ; B53A
    CLC                         ; B53D
    ADC #$02                    ; B53E
    STA EraserTilePos           ; B540
    LDA EraserTilePos+1         ; B543
    ADC #$00                    ; B546
    STA EraserTilePos+1         ; B548
    LDA EraserCellPos           ; B54B
    CLC                         ; B54E
    ADC #$01                    ; B54F
    STA EraserCellPos           ; B551
    LDA EraserCellPos+1         ; B554
    ADC #$00                    ; B557
    STA EraserCellPos+1         ; B559
    RTS                         ; B55C
ErasePaintedCell:
; cell at $0C00 + ($05B6): if 2 (painted) sets it back to 1, plus a neighbour chosen by the object's direction bits $0AD0,X
    LDA EraserCellPos           ; B55D
    STA $00                     ; B560
    LDA EraserCellPos+1         ; B562
    STA $01                     ; B565
    LDA $00                     ; B567
    CLC                         ; B569
    ADC #$00                    ; B56A
    STA $00                     ; B56C
    LDA $01                     ; B56E
    ADC #$0C                    ; B570
    STA $01                     ; B572
    LDY #$00                    ; B574
    LDA ($00),Y                 ; B576
    CMP #$02                    ; B578
    BNE B1C1_B5CF               ; B57A
    LDY #$00                    ; B57C
    LDA #$01                    ; B57E
    STA ($00),Y                 ; B580
    LDA ObjInitByte15,X         ; B582
    AND #$08                    ; B585
    BEQ B1C1_B592               ; B587
    LDY #$01                    ; B589
    LDA #$01                    ; B58B
    STA ($00),Y                 ; B58D
    JMP B1C1_B5D0               ; B58F
B1C1_B592:
    LDA ObjInitByte15,X         ; B592
    AND #$04                    ; B595
    BEQ B1C1_B5A2               ; B597
    LDY #$01                    ; B599
    LDA #$01                    ; B59B
    STA ($00),Y                 ; B59D
    JMP B1C1_B5D0               ; B59F
B1C1_B5A2:
    LDA ObjInitByte15,X         ; B5A2
    AND #$02                    ; B5A5
    BEQ B1C1_B5BF               ; B5A7
    LDA $00                     ; B5A9
    SEC                         ; B5AB
    SBC #$01                    ; B5AC
    STA $00                     ; B5AE
    LDA $01                     ; B5B0
    SBC #$00                    ; B5B2
    STA $01                     ; B5B4
    LDY #$00                    ; B5B6
    LDA #$01                    ; B5B8
    STA ($00),Y                 ; B5BA
    JMP B1C1_B5D0               ; B5BC
B1C1_B5BF:
    LDA ObjInitByte15,X         ; B5BF
    AND #$01                    ; B5C2
    BEQ B1C1_B5CF               ; B5C4
    LDY #$01                    ; B5C6
    LDA #$01                    ; B5C8
    STA ($00),Y                 ; B5CA
    JMP B1C1_B5D0               ; B5CC
B1C1_B5CF:
    RTS                         ; B5CF
B1C1_B5D0:
    LDA EraserTilePos           ; B5D0
    STA $02                     ; B5D3
    LDA EraserTilePos+1         ; B5D5
    STA $03                     ; B5D8
    LDA #$58                    ; B5DA
    STA $04                     ; B5DC
    LDA #$09                    ; B5DE
    STA $05                     ; B5E0
    LDA #$02                    ; B5E2
    STA $06                     ; B5E4
    LDA #$02                    ; B5E6
    STA $07                     ; B5E8
    JSR QueueScreenBlockX2      ; B5EA
    RTS                         ; B5ED
B1C1_B5EE:
    RTS                         ; B5EE
CheckPlayerCell:
; ReadMazeCell at the player cell ($0583, $0584); if non-zero sets $05CA and reads/paints the cell at ($0589, $058A)
    LDA PlayerTestRow           ; B5EF
    STA CellRow                 ; B5F2
    LDA PlayerTestCol           ; B5F5
    STA CellCol                 ; B5F8
    JSR ReadMazeCell            ; B5FB
    LDA CellValue               ; B5FE
    BEQ B1C1_B5EE               ; B601
    LDA #$01                    ; B603
    STA PlayerOnCell            ; B605
    LDA DrawCellRow             ; B608
    STA CellRow                 ; B60B
    LDA DrawCellCol             ; B60E
    STA CellCol                 ; B611
    JSR ReadMazeCell            ; B614
    LDA #$01                    ; B617
    STA CellValue               ; B619
    RTS                         ; B61C
ReadEnemy1TestCell:
; ReadMazeCell at ($0592, $0593)
    LDA Enemy1TestRow           ; B61D
    STA CellRow                 ; B620
    LDA Enemy1TestCol           ; B623
    STA CellCol                 ; B626
    JSR ReadMazeCell            ; B629
    RTS                         ; B62C
B1C1_B62D:
    LDA #$00                    ; B62D
    STA CellValue               ; B62F
    RTS                         ; B632
ReadEnemy2TestCell:
; ReadMazeCell at ($05A3, $05A4); $0585 = 0 (blocked) when that is enemy 1's cell ($0590, $0591)
    LDA Enemy2TestRow           ; B633
    CMP Enemy1Row               ; B636
    BNE B1C1_B643               ; B639
    LDA Enemy2TestCol           ; B63B
    CMP Enemy1Col               ; B63E
    BEQ B1C1_B62D               ; B641
B1C1_B643:
    LDA Enemy2TestRow           ; B643
    STA CellRow                 ; B646
    LDA Enemy2TestCol           ; B649
    STA CellCol                 ; B64C
    JSR ReadMazeCell            ; B64F
    RTS                         ; B652
ReadMazeCell:
; cell $0C00 + $0595 * 32 + $0594 into $0585; for object type 1 with $05CA set and a non-zero cell, writes 2 (painted)
    LDA CellRow                 ; B653
    BEQ B1C1_B66F               ; B656
    LDA CellOffset              ; B658
    CLC                         ; B65B
    ADC #$20                    ; B65C
    STA CellOffset              ; B65E
    LDA CellOffset+1            ; B661
    ADC #$00                    ; B664
    STA CellOffset+1            ; B666
    DEC CellRow                 ; B669
    JMP ReadMazeCell            ; B66C
B1C1_B66F:
    LDA CellOffset              ; B66F
    CLC                         ; B672
    ADC CellCol                 ; B673
    STA CellOffset              ; B676
    LDA CellOffset+1            ; B679
    ADC #$00                    ; B67C
    STA CellOffset+1            ; B67E
    LDA CellOffset              ; B681
    CLC                         ; B684
    ADC #$00                    ; B685
    STA $00                     ; B687
    LDA CellOffset+1            ; B689
    ADC #$0C                    ; B68C
    STA $01                     ; B68E
    LDY #$00                    ; B690
    LDA ($00),Y                 ; B692
    STA CellValue               ; B694
    LDA ObjHitClass,X           ; B697
    CMP #$01                    ; B69A
    BNE B1C1_B6AC               ; B69C
    LDA PlayerOnCell            ; B69E
    BEQ B1C1_B6AC               ; B6A1
    LDA CellValue               ; B6A3
    BEQ B1C1_B6AC               ; B6A6
    LDA #$02                    ; B6A8
    STA ($00),Y                 ; B6AA
B1C1_B6AC:
    LDA #$00                    ; B6AC
    STA CellOffset+1            ; B6AE
    STA CellOffset              ; B6B1
    RTS                         ; B6B4
DoubleBonusDigits:
; doubles the four decimal digits $05BC-$05BF with carries (via $05C0); 9999 when it overflows (after 8192)
    LDA #$00                    ; B6B5
    STA BonusCarry              ; B6B7
    LDA BonusDigits+3           ; B6BA
    CMP #$05                    ; B6BD
    BCC B1C1_B6C6               ; B6BF
    LDA #$01                    ; B6C1
    STA BonusCarry              ; B6C3
B1C1_B6C6:
    LDA BonusDigits+3           ; B6C6
    CLC                         ; B6C9
    ADC BonusDigits+3           ; B6CA
    STA BonusDigits+3           ; B6CD
    LDA BonusDigits+2           ; B6D0
    CMP #$05                    ; B6D3
    BCC B1C1_B6E0               ; B6D5
    LDA #$10                    ; B6D7
    CLC                         ; B6D9
    ADC BonusCarry              ; B6DA
    STA BonusCarry              ; B6DD
B1C1_B6E0:
    LDA BonusDigits+2           ; B6E0
    CLC                         ; B6E3
    ADC BonusDigits+2           ; B6E4
    STA BonusDigits+2           ; B6E7
    LDA BonusDigits+1           ; B6EA
    CMP #$05                    ; B6ED
    BCC B1C1_B6FA               ; B6EF
    LDA #$20                    ; B6F1
    CLC                         ; B6F3
    ADC BonusCarry              ; B6F4
    STA BonusCarry              ; B6F7
B1C1_B6FA:
    LDA BonusDigits+1           ; B6FA
    CLC                         ; B6FD
    ADC BonusDigits+1           ; B6FE
    STA BonusDigits+1           ; B701
    LDA BonusDigits             ; B704
    CMP #$05                    ; B707
    BCC B1C1_B71A               ; B709
    LDA #$09                    ; B70B
    STA BonusDigits             ; B70D
    STA BonusDigits+1           ; B710
    STA BonusDigits+2           ; B713
    STA BonusDigits+3           ; B716
    RTS                         ; B719
B1C1_B71A:
    LDA BonusDigits             ; B71A
    CLC                         ; B71D
    ADC BonusDigits             ; B71E
    STA BonusDigits             ; B721
    LDA BonusCarry              ; B724
    AND #$0F                    ; B727
    BEQ B1C1_B737               ; B729
    INC BonusDigits+2           ; B72B
    LDA BonusDigits+3           ; B72E
    SEC                         ; B731
    SBC #$0A                    ; B732
    STA BonusDigits+3           ; B734
B1C1_B737:
    LDA BonusCarry              ; B737
    AND #$F0                    ; B73A
    LSR A                       ; B73C
    LSR A                       ; B73D
    LSR A                       ; B73E
    LSR A                       ; B73F
    STA BonusCarry              ; B740
    BEQ B1C1_B78D               ; B743
    LDA BonusCarry              ; B745
    CMP #$03                    ; B748
    BNE B1C1_B765               ; B74A
    LDA BonusDigits+2           ; B74C
    SEC                         ; B74F
    SBC #$0A                    ; B750
    STA BonusDigits+2           ; B752
    LDA BonusDigits+1           ; B755
    SEC                         ; B758
    SBC #$0A                    ; B759
    STA BonusDigits+1           ; B75B
    INC BonusDigits+1           ; B75E
    INC BonusDigits             ; B761
    RTS                         ; B764
B1C1_B765:
    LDA BonusCarry              ; B765
    CMP #$02                    ; B768
    BNE B1C1_B779               ; B76A
    LDA BonusDigits+1           ; B76C
    SEC                         ; B76F
    SBC #$0A                    ; B770
    STA BonusDigits+1           ; B772
    INC BonusDigits             ; B775
    RTS                         ; B778
B1C1_B779:
    LDA BonusCarry              ; B779
    CMP #$01                    ; B77C
    BNE B1C1_B78D               ; B77E
    LDA BonusDigits+2           ; B780
    SEC                         ; B783
    SBC #$0A                    ; B784
    STA BonusDigits+2           ; B786
    INC BonusDigits+1           ; B789
    RTS                         ; B78C
B1C1_B78D:
    LDA #$00                    ; B78D
    STA BonusCarry              ; B78F
    RTS                         ; B792
ApplyPushStep:
; when $05CC = 2: moves the player cell ($0581/$0582) one step in direction $059B and clears $059B and $05CC; else $05CC = 1 while $059B is set
    LDA PushState               ; B793
    CMP #$02                    ; B796
    BNE B1C1_B7EC               ; B798
    LDA PushDir                 ; B79A
    CMP #$08                    ; B79D
    BNE B1C1_B7AD               ; B79F
    DEC PlayerRow               ; B7A1
    LDA PlayerRow               ; B7A4
    STA PlayerTestRow           ; B7A7
    JMP B1C1_B7E3               ; B7AA
B1C1_B7AD:
    LDA PushDir                 ; B7AD
    CMP #$04                    ; B7B0
    BNE B1C1_B7C0               ; B7B2
    INC PlayerRow               ; B7B4
    LDA PlayerRow               ; B7B7
    STA PlayerTestRow           ; B7BA
    JMP B1C1_B7E3               ; B7BD
B1C1_B7C0:
    LDA PushDir                 ; B7C0
    CMP #$02                    ; B7C3
    BNE B1C1_B7D3               ; B7C5
    DEC PlayerCol               ; B7C7
    LDA PlayerCol               ; B7CA
    STA PlayerTestCol           ; B7CD
    JMP B1C1_B7E3               ; B7D0
B1C1_B7D3:
    LDA PushDir                 ; B7D3
    CMP #$01                    ; B7D6
    BNE B1C1_B7E3               ; B7D8
    INC PlayerCol               ; B7DA
    LDA PlayerCol               ; B7DD
    STA PlayerTestCol           ; B7E0
B1C1_B7E3:
    LDA #$00                    ; B7E3
    STA PushDir                 ; B7E5
    STA PushState               ; B7E8
    RTS                         ; B7EB
B1C1_B7EC:
    LDA PushDir                 ; B7EC
    BEQ B1C1_B7F6               ; B7EF
    LDA #$01                    ; B7F1
    STA PushState               ; B7F3
B1C1_B7F6:
    RTS                         ; B7F6
StopObjectMotion:
; StopObjectY then StopObjectX for object X
    JSR StopObjectY             ; B7F7
    JSR StopObjectX             ; B7FA
    RTS                         ; B7FD
SetObjectAction:
; A to EVTAction,X; EVTConvert,X = (EVTConvert & $8F) | $80
    STA EVTAction,X             ; B7FE
    LDA EVTConvert,X            ; B801
    AND #$8F                    ; B804
    ORA #$80                    ; B806
    STA EVTConvert,X            ; B808
    RTS                         ; B80B
QueueMazeBlock:
; 2 x 2 block from screen offset $0954 to PPU ($02)
    LDA #$54                    ; B80C
    STA $04                     ; B80E
    LDA #$09                    ; B810
    STA $05                     ; B812
    LDA #$02                    ; B814
    STA $06                     ; B816
    LDA #$02                    ; B818
    STA $07                     ; B81A
    JSR QueueScreenBlockX2      ; B81C
    RTS                         ; B81F
AwardCatchBonus:
; $05BB = $60 (the movers wait), sound $12 ($07CD); from the second time on ($05CD) DoubleBonusDigits; AddBonusToScore, DrawScore
    LDA #$60                    ; B820
    STA MoverWaitTimer          ; B822
    LDA #$12                    ; B825
    STA SndRequest              ; B827
    LDA CatchCount              ; B82A
    BEQ B1C1_B832               ; B82D
    JSR DoubleBonusDigits       ; B82F
B1C1_B832:
    JSR AddBonusToScore         ; B832
    LDA #$01                    ; B835
    STA CatchCount              ; B837
    JSR DrawScore               ; B83A
    RTS                         ; B83D
CheckMazePainted:
; scans $0C00-$0EFF for a cell that is 1 (unpainted); returns at the first one found
    LDA RoundEndState           ; B83E
    BNE B1C1_B87D               ; B841
    LDA #$00                    ; B843
    STA PaintScanPtr            ; B845
    STA PaintScanPtr+1          ; B848
B1C1_B84B:
    LDA PaintScanPtr            ; B84B
    CLC                         ; B84E
    ADC #$00                    ; B84F
    STA $00                     ; B851
    LDA PaintScanPtr+1          ; B853
    ADC #$0C                    ; B856
    STA $01                     ; B858
    LDY #$00                    ; B85A
    LDA ($00),Y                 ; B85C
    CMP #$01                    ; B85E
    BEQ B1C1_B87D               ; B860
    LDA PaintScanPtr            ; B862
    CLC                         ; B865
    ADC #$01                    ; B866
    STA PaintScanPtr            ; B868
    LDA PaintScanPtr+1          ; B86B
    ADC #$00                    ; B86E
    STA PaintScanPtr+1          ; B870
    LDA PaintScanPtr+1          ; B873
    CMP #$03                    ; B876
    BCS B1C1_B87E               ; B878
    JMP B1C1_B84B               ; B87A
B1C1_B87D:
    RTS                         ; B87D
B1C1_B87E:
    LDA PaintScanPtr            ; B87E
    CMP #$A0                    ; B881
    BCS B1C1_B888               ; B883
    JMP B1C1_B84B               ; B885
B1C1_B888:
    LDA #$01                    ; B888
    STA RoundEndState           ; B88A
    INC RoundNumber             ; B88D
    LDA RoundDigits+1           ; B890
    CMP #$09                    ; B893
    BEQ B1C1_B89B               ; B895
    INC RoundDigits+1           ; B897
    RTS                         ; B89A
B1C1_B89B:
    INC RoundDigits             ; B89B
    LDA #$00                    ; B89E
    STA RoundDigits+1           ; B8A0
    RTS                         ; B8A3
AddEnemy1Direction:
; A to list $05E2 at index $059A
    LDY Enemy1DirIndex          ; B8A4
    STA Enemy1DirList,Y         ; B8A7
    INC Enemy1DirIndex          ; B8AA
    RTS                         ; B8AD
AddEnemy2Direction:
; A to list $05EC at index $05A2
    LDY Enemy2DirIndex          ; B8AE
    STA Enemy2DirList,Y         ; B8B1
    INC Enemy2DirIndex          ; B8B4
    RTS                         ; B8B7
AdvanceDrawCell:
; moves ($0589, $058A) one cell in direction $0588 (1 right, 2 left, 4 down, 8 up) then DrawMazeBlock
    LDA PlayerDir               ; B8B8
    CMP #$01                    ; B8BB
    BNE B1C1_B8C2               ; B8BD
    INC DrawCellCol             ; B8BF
B1C1_B8C2:
    LDA PlayerDir               ; B8C2
    CMP #$02                    ; B8C5
    BNE B1C1_B8CC               ; B8C7
    DEC DrawCellCol             ; B8C9
B1C1_B8CC:
    LDA PlayerDir               ; B8CC
    CMP #$04                    ; B8CF
    BNE B1C1_B8D6               ; B8D1
    INC DrawCellRow             ; B8D3
B1C1_B8D6:
    LDA PlayerDir               ; B8D6
    CMP #$08                    ; B8D9
    BNE B1C1_B8E0               ; B8DB
    DEC DrawCellRow             ; B8DD
B1C1_B8E0:
    JSR DrawMazeBlock           ; B8E0
    RTS                         ; B8E3
B1C1_B8E4:
    LDA StateMajor              ; B8E4
    AND #$0F                    ; B8E6
    JSR JumpTableA              ; B8E8
    .word State40               ; B8EB
    .word State41               ; B8ED
    .word State42               ; B8EF
State40:
    LDA #$88                    ; B8F1
    STA PPUCTRL_Shadow          ; B8F3
    LDA PPUMASK_Shadow          ; B8F5
    ORA #$1E                    ; B8F7
    STA PPUMASK_Shadow          ; B8F9
    LDA #$40                    ; B8FB
    STA Reg2010_Shadow          ; B8FD
    LDA #$00                    ; B8FF
    JSR FillScoreDigits         ; B901
    STA RoundDigits             ; B904
    LDA #$01                    ; B907
    STA RoundNumber             ; B909
    STA RoundDigits+1           ; B90C
    LDA #$03                    ; B90F
    STA RoundEndState           ; B911
    LDA #$09                    ; B914
    STA LivesLeft               ; B916
    LDA #$41                    ; B919
    JSR SetStateMajor           ; B91B
    LDA #$00                    ; B91E
    STA SndRequest              ; B920
    RTS                         ; B923
State41:
    LDA #$00                    ; B924
    STA PadHeld                 ; B926
    LDA RoundNumber             ; B928
    CMP #$1F                    ; B92B
    BCC B1C1_B932               ; B92D
    JMP ReturnToMenu            ; B92F
B1C1_B932:
    LDA #$00                    ; B932
    STA CameraY                 ; B934
    STA CameraY+1               ; B936
    STA CameraX                 ; B938
    STA CameraX+1               ; B93A
    LDA #$00                    ; B93C
    STA StageStartNametable     ; B93E
    STA StageStartScrollY       ; B940
    STA StageStartScrollX       ; B942
    STA PadHeld                 ; B944
    JSR StopObjectMotion        ; B946
    LDA RoundEndState           ; B949
    CMP #$03                    ; B94C
    BNE B1C1_B98F               ; B94E
    LDA #$00                    ; B950
    STA BonusDigits             ; B952
    STA BonusDigits+1           ; B955
    STA BonusDigits+2           ; B958
    STA EraserTimer             ; B95B
    STA CatchCount              ; B95E
    LDA #$01                    ; B961
    STA BonusDigits+3           ; B963
    JSR DrawScore               ; B966
    LDA RoundNumber             ; B969
    ASL A                       ; B96C
    ASL A                       ; B96D
    TAY                         ; B96E
    LDA LC3C1,Y                 ; B96F
    STA TimerDigits+2           ; B972
    LDA LC3C2,Y                 ; B975
    STA TimerDigits+1           ; B978
    LDA LC3C4,Y                 ; B97B
    STA TimerDigits             ; B97E
    LDA LC3C3,Y                 ; B981
    STA StageNumber             ; B984
    JSR LoadStage               ; B986
    JSR DrawRoundTimer          ; B989
    JSR LoadMazeGrid            ; B98C
B1C1_B98F:
    JSR ResetRoundState         ; B98F
    JSR SpawnRoundObjects       ; B992
    LDA #$42                    ; B995
    JSR SetStateMajor           ; B997
    LDA #$00                    ; B99A
    STA ScrollX                 ; B99C
    LDA #$00                    ; B99E
    STA ScrollY                 ; B9A0
    RTS                         ; B9A2
B1C1_B9A3:
    JSR ClearAllObjects         ; B9A3
    JSR QueueGameOverBlock      ; B9A6
    INC GameOverTimer           ; B9A9
    LDA GameOverTimer           ; B9AC
    CMP #$40                    ; B9AF
    BCC B1C1_B9B6               ; B9B1
    JMP ReturnToMenu            ; B9B3
B1C1_B9B6:
    RTS                         ; B9B6
B1C1_B9B7:
    LDA #$00                    ; B9B7
    STA PushDir                 ; B9B9
    STA PushState               ; B9BC
    DEC LivesLeft               ; B9BF
    JSR ClearAllObjects         ; B9C2
    LDA #$41                    ; B9C5
    JSR SetStateMajor           ; B9C7
    RTS                         ; B9CA
State42:
    LDA LivesLeft               ; B9CB
    BEQ B1C1_B9A3               ; B9CE
    LDA RoundEndState           ; B9D0
    BEQ B1C1_BA17               ; B9D3
    JSR ClearAllObjects         ; B9D5
    LDA RoundEndState           ; B9D8
    CMP #$02                    ; B9DB
    BEQ B1C1_B9B7               ; B9DD
    CMP #$03                    ; B9DF
    BEQ B1C1_BA03               ; B9E1
    LDA #$00                    ; B9E3
    STA PlayerDir               ; B9E5
    LDA RoundNumber             ; B9E8
    CMP #$1F                    ; B9EB
    BCS B1C1_B9F9               ; B9ED
    JSR ShowRoundClearMessage   ; B9EF
    JSR DrawScore               ; B9F2
    JSR UpdateRoundTimer        ; B9F5
    RTS                         ; B9F8
B1C1_B9F9:
    JSR ShowLastRoundMessage    ; B9F9
    JSR DrawScore               ; B9FC
    JSR UpdateRoundTimer        ; B9FF
    RTS                         ; BA02
B1C1_BA03:
    LDA PadHeld                 ; BA03
    BEQ B1C1_BA16               ; BA05
    LDA RoundNumber             ; BA07
    CMP #$1F                    ; BA0A
    BCC B1C1_BA11               ; BA0C
    JMP ReturnToMenu            ; BA0E
B1C1_BA11:
    LDA #$41                    ; BA11
    JSR SetStateMajor           ; BA13
B1C1_BA16:
    RTS                         ; BA16
B1C1_BA17:
    LDA PushDir                 ; BA17
    BNE B1C1_BA1F               ; BA1A
    JSR HandlePause             ; BA1C
B1C1_BA1F:
    LDA MoverWaitTimer          ; BA1F
    BNE B1C1_BA2B               ; BA22
    JSR RandomNext              ; BA24
    JSR UpdateRoundTimer        ; BA27
    RTS                         ; BA2A
B1C1_BA2B:
    DEC MoverWaitTimer          ; BA2B
    RTS                         ; BA2E
SpawnRoundObjects:
; SpawnPlayer, SpawnEnemy1, SpawnEnemy2 and objects of record types 3, 4, 5 and 7-11
    JSR SpawnPlayer             ; BA2F
    JSR SpawnEnemy1             ; BA32
    JSR SpawnEnemy2             ; BA35
    JSR SpawnType3Object        ; BA38
    JSR SpawnType4Object        ; BA3B
    JSR SpawnType5Object        ; BA3E
    JSR SpawnType7Object        ; BA41
    JSR SpawnType8Object        ; BA44
    JSR SpawnType9Object        ; BA47
    JSR SpawnType10Object       ; BA4A
    JSR SpawnType11Object       ; BA4D
    RTS                         ; BA50
ResetRoundState:
; clears the round variables ($0585-$05D8) and draws digits $05CE/$05CF with QueueDigitTile
    LDA #$00                    ; BA51
    STA CellOffset+1            ; BA53
    STA CellOffset              ; BA56
    STA CellValue               ; BA59
    STA DrawCellCol             ; BA5C
    STA DrawCellRow             ; BA5F
    STA TimerFrames             ; BA62
    STA TimerSteps              ; BA65
    STA Enemy1DirIndex          ; BA68
    STA PushDir                 ; BA6B
    STA EraserLeg               ; BA6E
    STA MessageShown            ; BA71
    STA PushState               ; BA74
    STA RoundEndState           ; BA77
    STA MoverWaitTimer          ; BA7A
    STA PlayerOnCell            ; BA7D
    STA GameOverTimer           ; BA80
    STA BonusCarry              ; BA83
    STA CaughtFlag              ; BA86
    LDA #$01                    ; BA89
    STA PlayerStepFlag          ; BA8B
    LDA #$08                    ; BA8E
    STA PlayerStepCount         ; BA90
    STA Enemy1StepCount         ; BA93
    STA Enemy2StepCount         ; BA96
    LDA RoundDigits             ; BA99
    ASL A                       ; BA9C
    TAY                         ; BA9D
    LDA #$C4                    ; BA9E
    STA $02                     ; BAA0
    LDA #$05                    ; BAA2
    STA $03                     ; BAA4
    JSR QueueDigitTile          ; BAA6
    LDA RoundDigits+1           ; BAA9
    ASL A                       ; BAAC
    TAY                         ; BAAD
    LDA #$04                    ; BAAE
    STA $02                     ; BAB0
    LDA #$06                    ; BAB2
    STA $03                     ; BAB4
    JSR QueueDigitTile          ; BAB6
    RTS                         ; BAB9
SpawnPlayer:
; slot 0 at cell ($11, $15) with SpawnObjectSlot0
    LDA #$00                    ; BABA
    STA SpawnType               ; BABC
    LDA #$A8                    ; BABF
    STA SpawnY                  ; BAC1
    LDA #$15                    ; BAC4
    STA PlayerRow               ; BAC6
    STA PlayerTestRow           ; BAC9
    LDA #$00                    ; BACC
    STA SpawnYHi                ; BACE
    LDA #$88                    ; BAD1
    STA SpawnX                  ; BAD3
    LDA #$11                    ; BAD6
    STA PlayerCol               ; BAD8
    STA PlayerTestCol           ; BADB
    LDA #$00                    ; BADE
    STA SpawnXHi                ; BAE0
    LDA #$0A                    ; BAE3
    STA SpawnSpriteAttr         ; BAE5
    LDA #$01                    ; BAE8
    STA SpawnHitClass           ; BAEA
    JSR InitSpawnRecord         ; BAED
    JSR SpawnObjectSlot0        ; BAF0
    RTS                         ; BAF3
SpawnEnemy1:
; slot 1 at cell ($0E, $0D) ($0590/$0591)
    LDA #$01                    ; BAF4
    STA SpawnType               ; BAF6
    LDA #$68                    ; BAF9
    STA SpawnY                  ; BAFB
    LDA #$0D                    ; BAFE
    STA Enemy1Row               ; BB00
    LDA #$00                    ; BB03
    STA SpawnYHi                ; BB05
    LDA #$70                    ; BB08
    STA SpawnX                  ; BB0A
    LDA #$0E                    ; BB0D
    STA Enemy1Col               ; BB0F
    LDA #$00                    ; BB12
    STA SpawnXHi                ; BB14
    LDA #$2A                    ; BB17
    STA SpawnSpriteAttr         ; BB19
    LDA #$05                    ; BB1C
    STA SpawnHitClass           ; BB1E
    JSR SpawnFromRecord         ; BB21
    RTS                         ; BB24
SpawnEnemy2:
; slot 2 at cell ($14, $0D) ($05A0/$05A1)
    LDA #$02                    ; BB25
    STA SpawnType               ; BB27
    LDA #$68                    ; BB2A
    STA SpawnY                  ; BB2C
    LDA #$0D                    ; BB2F
    STA Enemy2Row               ; BB31
    LDA #$00                    ; BB34
    STA SpawnYHi                ; BB36
    LDA #$A0                    ; BB39
    STA SpawnX                  ; BB3B
    LDA #$14                    ; BB3E
    STA Enemy2Col               ; BB40
    LDA #$00                    ; BB43
    STA SpawnXHi                ; BB45
    LDA #$4A                    ; BB48
    STA SpawnSpriteAttr         ; BB4A
    LDA #$05                    ; BB4D
    STA SpawnHitClass           ; BB4F
    JSR SpawnFromRecord         ; BB52
    RTS                         ; BB55
SpawnType3Object:
; record type 3 at X $88, Y $40, hit class 3 (SpawnFromRecord)
    LDA #$03                    ; BB56
    STA SpawnType               ; BB58
    LDA #$40                    ; BB5B
    STA SpawnY                  ; BB5D
    LDA #$00                    ; BB60
    STA SpawnYHi                ; BB62
    LDA #$88                    ; BB65
    STA SpawnX                  ; BB67
    LDA #$00                    ; BB6A
    STA SpawnXHi                ; BB6C
    LDA #$6A                    ; BB6F
    STA SpawnSpriteAttr         ; BB71
    LDA #$03                    ; BB74
    STA SpawnHitClass           ; BB76
    JSR SpawnFromRecord         ; BB79
    RTS                         ; BB7C
SpawnType4Object:
; record type 4 at X $68, Y $B8, hit class 4
    LDA #$04                    ; BB7D
    STA SpawnType               ; BB7F
    LDA #$B8                    ; BB82
    STA SpawnY                  ; BB84
    LDA #$00                    ; BB87
    STA SpawnYHi                ; BB89
    LDA #$68                    ; BB8C
    STA SpawnX                  ; BB8E
    LDA #$00                    ; BB91
    STA SpawnXHi                ; BB93
    LDA #$6A                    ; BB96
    STA SpawnSpriteAttr         ; BB98
    LDA #$04                    ; BB9B
    STA SpawnHitClass           ; BB9D
    JSR SpawnFromRecord         ; BBA0
    RTS                         ; BBA3
SpawnType5Object:
; record type 5 at 0,0
    LDA #$05                    ; BBA4
    STA SpawnType               ; BBA6
    LDA #$00                    ; BBA9
    STA SpawnYHi                ; BBAB
    STA SpawnY                  ; BBAE
    STA SpawnX                  ; BBB1
    STA SpawnXHi                ; BBB4
    LDA #$6A                    ; BBB7
    STA SpawnSpriteAttr         ; BBB9
    JSR SpawnFromRecord         ; BBBC
    RTS                         ; BBBF
SpawnType7Object:
; record type 7 at X $80, Y $70
    LDA #$07                    ; BBC0
    STA SpawnType               ; BBC2
    LDA #$70                    ; BBC5
    STA SpawnY                  ; BBC7
    LDA #$80                    ; BBCA
    STA SpawnX                  ; BBCC
    LDA #$00                    ; BBCF
    STA SpawnYHi                ; BBD1
    STA SpawnXHi                ; BBD4
    LDA #$6A                    ; BBD7
    STA SpawnSpriteAttr         ; BBD9
    LDA #$00                    ; BBDC
    STA SpawnHitClass           ; BBDE
    JSR SpawnFromRecord         ; BBE1
    RTS                         ; BBE4
SpawnType8Object:
; record type 8 at X $88, Y $70
    LDA #$08                    ; BBE5
    STA SpawnType               ; BBE7
    LDA #$70                    ; BBEA
    STA SpawnY                  ; BBEC
    LDA #$88                    ; BBEF
    STA SpawnX                  ; BBF1
    LDA #$00                    ; BBF4
    STA SpawnYHi                ; BBF6
    STA SpawnXHi                ; BBF9
    LDA #$6A                    ; BBFC
    STA SpawnSpriteAttr         ; BBFE
    LDA #$00                    ; BC01
    STA SpawnHitClass           ; BC03
    JSR SpawnFromRecord         ; BC06
    RTS                         ; BC09
SpawnType9Object:
; record type 9 at X $90, Y $70
    LDA #$09                    ; BC0A
    STA SpawnType               ; BC0C
    LDA #$70                    ; BC0F
    STA SpawnY                  ; BC11
    LDA #$90                    ; BC14
    STA SpawnX                  ; BC16
    LDA #$00                    ; BC19
    STA SpawnYHi                ; BC1B
    STA SpawnXHi                ; BC1E
    LDA #$6A                    ; BC21
    STA SpawnSpriteAttr         ; BC23
    LDA #$00                    ; BC26
    STA SpawnHitClass           ; BC28
    JSR SpawnFromRecord         ; BC2B
    RTS                         ; BC2E
SpawnType10Object:
; record type $0A at X $98, Y $70
    LDA #$0A                    ; BC2F
    STA SpawnType               ; BC31
    LDA #$70                    ; BC34
    STA SpawnY                  ; BC36
    LDA #$98                    ; BC39
    STA SpawnX                  ; BC3B
    LDA #$00                    ; BC3E
    STA SpawnYHi                ; BC40
    STA SpawnXHi                ; BC43
    LDA #$6A                    ; BC46
    STA SpawnSpriteAttr         ; BC48
    LDA #$00                    ; BC4B
    STA SpawnHitClass           ; BC4D
    JSR SpawnFromRecord         ; BC50
    RTS                         ; BC53
SpawnType11Object:
; record type $0B at X $CB, Y $C0
    LDA #$0B                    ; BC54
    STA SpawnType               ; BC56
    LDA #$C0                    ; BC59
    STA SpawnY                  ; BC5B
    LDA #$CB                    ; BC5E
    STA SpawnX                  ; BC60
    LDA #$00                    ; BC63
    STA SpawnYHi                ; BC65
    STA SpawnXHi                ; BC68
    LDA #$6A                    ; BC6B
    STA SpawnSpriteAttr         ; BC6D
    JSR SpawnFromRecord         ; BC70
    RTS                         ; BC73
InitSpawnRecord:
; clears the spawn record fields $0503-$0511 ($050C = $FF, $050E = 2) and points $04/$05 at $0502
    LDA #$00                    ; BC74
    STA SpawnAction             ; BC76
    LDA #$00                    ; BC79
    STA SpawnAnimSet            ; BC7B
    LDA #$00                    ; BC7E
    STA SpawnAngle              ; BC80
    LDA #$00                    ; BC83
    STA SpawnFlags              ; BC85
    LDA #$FF                    ; BC88
    STA SpawnHealth             ; BC8A
    LDA #$00                    ; BC8D
    STA SpawnDamage             ; BC8F
    LDA #$02                    ; BC92
    STA SpawnProBank            ; BC94
    LDA #$00                    ; BC97
    STA SpawnFrameBank          ; BC99
    LDA #$00                    ; BC9C
    STA SpawnByte15             ; BC9E
    LDA #$02                    ; BCA1
    STA $04                     ; BCA3
    LDA #$05                    ; BCA5
    STA $05                     ; BCA7
    RTS                         ; BCA9
B1C1_BCAA:
    LDA RoundEndState           ; BCAA
    BNE B1C1_BCB2               ; BCAD
    DEC LivesLeft               ; BCAF
B1C1_BCB2:
    LDA #$03                    ; BCB2
    STA RoundEndState           ; BCB4
    RTS                         ; BCB7
UpdateRoundTimer:
; frame count $058B: every 96 frames (every 4 when $05B8 = 1) $058C - 1 and DrawRoundTimer
    LDA TimerDigits+2           ; BCB8
    BNE B1C1_BCC7               ; BCBB
    LDA TimerDigits+1           ; BCBD
    BNE B1C1_BCC7               ; BCC0
    LDA TimerDigits             ; BCC2
    BEQ B1C1_BCAA               ; BCC5
B1C1_BCC7:
    INC TimerFrames             ; BCC7
    LDA RoundEndState           ; BCCA
    CMP #$01                    ; BCCD
    BEQ B1C1_BCDB               ; BCCF
    LDA TimerFrames             ; BCD1
    CMP #$60                    ; BCD4
    BCC B1C1_BD03               ; BCD6
    JMP B1C1_BCE2               ; BCD8
B1C1_BCDB:
    LDA TimerFrames             ; BCDB
    CMP #$04                    ; BCDE
    BCC B1C1_BD03               ; BCE0
B1C1_BCE2:
    INC TimerSteps              ; BCE2
    INC EraserTimer             ; BCE5
    LDA #$00                    ; BCE8
    STA TimerFrames             ; BCEA
    LDA TimerDigits             ; BCED
    BEQ B1C1_BD04               ; BCF0
    DEC TimerDigits             ; BCF2
    JSR DrawRoundTimer          ; BCF5
    LDA RoundEndState           ; BCF8
    CMP #$01                    ; BCFB
    BNE B1C1_BD03               ; BCFD
    JSR AddHundredToScore       ; BCFF
    RTS                         ; BD02
B1C1_BD03:
    RTS                         ; BD03
B1C1_BD04:
    LDA TimerDigits+1           ; BD04
    BEQ B1C1_BD1F               ; BD07
    DEC TimerDigits+1           ; BD09
    LDA #$09                    ; BD0C
    STA TimerDigits             ; BD0E
    JSR DrawRoundTimer          ; BD11
    LDA RoundEndState           ; BD14
    CMP #$01                    ; BD17
    BNE B1C1_BD03               ; BD19
    JSR AddHundredToScore       ; BD1B
    RTS                         ; BD1E
B1C1_BD1F:
    LDA TimerDigits+2           ; BD1F
    BEQ B1C1_BD03               ; BD22
    DEC TimerDigits+2           ; BD24
    LDA #$09                    ; BD27
    STA TimerDigits+1           ; BD29
    STA TimerDigits             ; BD2C
    JSR DrawRoundTimer          ; BD2F
    LDA RoundEndState           ; BD32
    CMP #$01                    ; BD35
    BNE B1C1_BD03               ; BD37
    JSR AddHundredToScore       ; BD39
    RTS                         ; BD3C
DrawRoundTimer:
; digits $058E/$058D/$058C at PPU $0344, $0384, $03C4
    LDA TimerDigits+2           ; BD3D
    ASL A                       ; BD40
    TAY                         ; BD41
    LDA #$44                    ; BD42
    STA $02                     ; BD44
    LDA #$03                    ; BD46
    STA $03                     ; BD48
    JSR QueueDigitTile          ; BD4A
    LDA TimerDigits+1           ; BD4D
    ASL A                       ; BD50
    TAY                         ; BD51
    LDA #$84                    ; BD52
    STA $02                     ; BD54
    LDA #$03                    ; BD56
    STA $03                     ; BD58
    JSR QueueDigitTile          ; BD5A
    LDA TimerDigits             ; BD5D
    ASL A                       ; BD60
    TAY                         ; BD61
    LDA #$C4                    ; BD62
    STA $02                     ; BD64
    LDA #$03                    ; BD66
    STA $03                     ; BD68
    JSR QueueDigitTile          ; BD6A
    RTS                         ; BD6D
LoadMazeGrid:
; copies $03C0 bytes from $C001 to the maze grid at $0C00 (CopyMemory); starts with an unused read of $5800
    LDA $5800                   ; BD6E
    LDA #<LC001                 ; BD71
    STA $04                     ; BD73
    LDA #>LC001                 ; BD75
    STA $05                     ; BD77
    LDA #$00                    ; BD79
    STA $02                     ; BD7B
    LDA #$0C                    ; BD7D
    STA $03                     ; BD7F
    LDA #$C0                    ; BD81
    STA $06                     ; BD83
    LDA #$03                    ; BD85
    STA $07                     ; BD87
    JSR CopyMemory              ; BD89
    RTS                         ; BD8C
SpawnPauseObject:
; called by HandlePause ($E739) when Start pauses: record $0502 type 6 at object 0's position, SpawnObjectSlots1to11
    LDY #$00                    ; BD8D
    LDA #$06                    ; BD8F
    STA SpawnType               ; BD91
    LDA #$00                    ; BD94
    STA SpawnAction             ; BD96
    LDA #$00                    ; BD99
    STA SpawnAnimSet            ; BD9B
    LDA #$00                    ; BD9E
    STA SpawnAngle              ; BDA0
    LDA EVTYPosiL,Y             ; BDA3
    STA SpawnY                  ; BDA6
    LDA ObjYHi,Y                ; BDA9
    STA SpawnYHi                ; BDAC
    LDA EVTXPosiL,Y             ; BDAF
    STA SpawnX                  ; BDB2
    LDA ObjXHi,Y                ; BDB5
    STA SpawnXHi                ; BDB8
    LDA #$00                    ; BDBB
    STA SpawnHitClass           ; BDBD
    LDA #$00                    ; BDC0
    STA SpawnFlags              ; BDC2
    LDA #$FF                    ; BDC5
    STA SpawnHealth             ; BDC7
    LDA #$00                    ; BDCA
    STA SpawnDamage             ; BDCC
    LDA #$02                    ; BDCF
    STA SpawnProBank            ; BDD1
    LDA #$00                    ; BDD4
    STA SpawnFrameBank          ; BDD6
    LDA #$6A                    ; BDD9
    STA SpawnSpriteAttr         ; BDDB
    LDA #$00                    ; BDDE
    STA SpawnByte15             ; BDE0
    LDA #$02                    ; BDE3
    STA $04                     ; BDE5
    LDA #$05                    ; BDE7
    STA $05                     ; BDE9
    JSR EmptyRoutine            ; BDEB
    JSR SpawnObjectSlots1to11   ; BDEE
    RTS                         ; BDF1
AddHundredToScore:
; score digit $05C5 + 1 with carry into $05C4-$05C1; all seven digits 9 when it overflows; called per timer step while $05B8 = 1
    LDA ScoreDigits+4           ; BDF2
    CMP #$09                    ; BDF5
    BEQ B1C1_BDFD               ; BDF7
    INC ScoreDigits+4           ; BDF9
    RTS                         ; BDFC
B1C1_BDFD:
    LDA ScoreDigits+3           ; BDFD
    CMP #$09                    ; BE00
    BEQ B1C1_BE0D               ; BE02
    INC ScoreDigits+3           ; BE04
    LDA #$00                    ; BE07
    STA ScoreDigits+4           ; BE09
    RTS                         ; BE0C
B1C1_BE0D:
    LDA ScoreDigits+2           ; BE0D
    CMP #$09                    ; BE10
    BEQ B1C1_BE1D               ; BE12
    INC ScoreDigits+2           ; BE14
    LDA #$00                    ; BE17
    STA ScoreDigits+3           ; BE19
    RTS                         ; BE1C
B1C1_BE1D:
    LDA ScoreDigits+1           ; BE1D
    CMP #$09                    ; BE20
    BEQ B1C1_BE2D               ; BE22
    INC ScoreDigits+1           ; BE24
    LDA #$00                    ; BE27
    STA ScoreDigits+2           ; BE29
    RTS                         ; BE2C
B1C1_BE2D:
    LDA ScoreDigits             ; BE2D
    CMP #$09                    ; BE30
    BEQ B1C1_BE3D               ; BE32
    INC ScoreDigits             ; BE34
    LDA #$00                    ; BE37
    STA ScoreDigits+1           ; BE39
    RTS                         ; BE3C
B1C1_BE3D:
    LDA #$09                    ; BE3D
    JSR FillScoreDigits         ; BE3F
    RTS                         ; BE42
B1C1_BE43:
    RTS                         ; BE43
ShowRoundClearMessage:
; once ($05D1): 4 x 2 block from screen offset $095C at PPU $03DE, QueueTwoMazeBlocks, then waits for the NMI
    LDA MessageShown            ; BE44
    BNE B1C1_BE43               ; BE47
    LDA #$5C                    ; BE49
    STA $04                     ; BE4B
    LDA #$09                    ; BE4D
    STA $05                     ; BE4F
    LDA #$DE                    ; BE51
    STA $02                     ; BE53
    LDA #$03                    ; BE55
    STA $03                     ; BE57
    LDA #$04                    ; BE59
    STA $06                     ; BE5B
    LDA #$02                    ; BE5D
    STA $07                     ; BE5F
    JSR QueueScreenBlockX2      ; BE61
    JSR QueueTwoMazeBlocks      ; BE64
    LDA #$01                    ; BE67
    STA MessageShown            ; BE69
    LDA NMIFlag                 ; BE6C
    AND #$7F                    ; BE6E
    STA NMIFlag                 ; BE70
    JSR WaitNMI                 ; BE72
    RTS                         ; BE75
QueueGameOverBlock:
; 8 x 2 block from screen offset $0964 to PPU $03DA; called each frame when lives $05C8 are 0, before ReturnToMenu after 64 frames
    LDA #$64                    ; BE76
    STA $04                     ; BE78
    LDA #$09                    ; BE7A
    STA $05                     ; BE7C
    LDA #$DA                    ; BE7E
    STA $02                     ; BE80
    LDA #$03                    ; BE82
    STA $03                     ; BE84
    LDA #$08                    ; BE86
    STA $06                     ; BE88
    LDA #$02                    ; BE8A
    STA $07                     ; BE8C
    JSR QueueScreenBlockX2      ; BE8E
    RTS                         ; BE91
; data region $383E92-$383E92 (unused): bank 1C1 $BE92: the first byte ($09) of the 20-byte table of ten pairs 9/0, 8/1, ... 0/9 that the next line identifies as referenced by nothing (no absolute or indexed operand, word or immediate pair in the module refers to $BE80-$BEAF). Its only read flag is the dummy read after the RTS at $BE91
    .byte $09
; data region $383E93-$383EA5 (unused): bank 1C1 $BE93-$BEA5: the rest of a 20-byte table at $BE92 (ten byte pairs 9/0, 8/1, ..., 0/9, each summing to 9; its first byte identified) between QueueGameOverBlock and FillScoreDigits; no absolute or indexed operand, word or immediate pair in the module refers to $BE80-$BEAF, and the bytes occur nowhere else in the module
    .byte $00,$08,$01,$07,$02,$06,$03,$05,$04,$04,$05,$03,$06,$02,$07,$01
    .byte $08,$00,$09
FillScoreDigits:
; A to all seven score digits $05C1-$05C7
    STA ScoreDigits             ; BEA6
    STA ScoreDigits+1           ; BEA9
    STA ScoreDigits+2           ; BEAC
    STA ScoreDigits+3           ; BEAF
    STA ScoreDigits+4           ; BEB2
    STA ScoreDigits+5           ; BEB5
    STA ScoreDigits+6           ; BEB8
    RTS                         ; BEBB
SetScoreCarryBit1:
; AddBonusToScore: when score digit $05C6 is $0A or more, $05C0 += 2
; data region $383EBC-$383EBC (code): bank 1C1 $BEBC: the opcode of LDA $05C6 at $BEBC, the entry of the first score-carry routine, called by JSR $BEBC at $C501 and $C538 in AddBonusToScore (decoded code in bank 1C6); the next line holds the rest. Its only read flag is the dummy read after the RTS at $BEBB
    LDA ScoreDigits+5           ; BEBC
    CMP #$0A                    ; BEBF
    BCC B1C1_BECC               ; BEC1
    LDA #$02                    ; BEC3
    CLC                         ; BEC5
    ADC BonusCarry              ; BEC6
    STA BonusCarry              ; BEC9
B1C1_BECC:
    RTS                         ; BECC
SetScoreCarryBit2:
; when score digit $05C5 is $0A or more, $05C0 += 4
    LDA ScoreDigits+4           ; BECD
    CMP #$0A                    ; BED0
    BCC B1C1_BECC               ; BED2
    LDA #$04                    ; BED4
    CLC                         ; BED6
    ADC BonusCarry              ; BED7
    STA BonusCarry              ; BEDA
    RTS                         ; BEDD
SetScoreCarryBit3:
; when score digit $05C4 is $0A or more, $05C0 += 8
    LDA ScoreDigits+3           ; BEDE
    CMP #$0A                    ; BEE1
    BCC B1C1_BECC               ; BEE3
    LDA #$08                    ; BEE5
    CLC                         ; BEE7
    ADC BonusCarry              ; BEE8
    STA BonusCarry              ; BEEB
    RTS                         ; BEEE
SpawnFromRecord:
; InitSpawnRecord then SpawnObjectSlots1to11
    JSR InitSpawnRecord         ; BEEF
    JSR SpawnObjectSlots1to11   ; BEF2
    RTS                         ; BEF5
QueueTwoMazeBlocks:
; the maze block $0954 as 2 x 1 tiles at PPU $0220 and 1 x 2 tiles at PPU $059A
    LDA #$54                    ; BEF6
    STA $04                     ; BEF8
    LDA #$09                    ; BEFA
    STA $05                     ; BEFC
    LDA #$20                    ; BEFE
    STA $02                     ; BF00
    LDA #$02                    ; BF02
    STA $03                     ; BF04
    LDA #$02                    ; BF06
    STA $06                     ; BF08
    LDA #$01                    ; BF0A
    STA $07                     ; BF0C
    JSR QueueScreenBlockX2      ; BF0E
    LDA #$54                    ; BF11
    STA $04                     ; BF13
    LDA #$09                    ; BF15
    STA $05                     ; BF17
    LDA #$9A                    ; BF19
    STA $02                     ; BF1B
    LDA #$05                    ; BF1D
    STA $03                     ; BF1F
    LDA #$01                    ; BF21
    STA $06                     ; BF23
    LDA #$02                    ; BF25
    STA $07                     ; BF27
    JSR QueueScreenBlockX2      ; BF29
    RTS                         ; BF2C
B1C1_BF2D:
    RTS                         ; BF2D
ShowLastRoundMessage:
; once ($05D1), when round $05C9 >= $1F: 12 x 2 block from screen offset $0A00 at PPU $03D8, then waits for the NMI
    LDA MessageShown            ; BF2E
    BNE B1C1_BF2D               ; BF31
    LDA #$00                    ; BF33
    STA $04                     ; BF35
    LDA #$0A                    ; BF37
    STA $05                     ; BF39
    LDA #$D8                    ; BF3B
    STA $02                     ; BF3D
    LDA #$03                    ; BF3F
    STA $03                     ; BF41
    LDA #$0C                    ; BF43
    STA $06                     ; BF45
    LDA #$02                    ; BF47
    STA $07                     ; BF49
    JSR QueueScreenBlockX2      ; BF4B
    LDA #$01                    ; BF4E
    STA MessageShown            ; BF50
    LDA NMIFlag                 ; BF53
    AND #$7F                    ; BF55
    STA NMIFlag                 ; BF57
    JSR WaitNMI                 ; BF59
    RTS                         ; BF5C
; data region $383F5D-$383F5D (other): bank 1C1 $BF5D: the first byte of the $00 fill after the last routine of the bank (RTS at $BF5C) that the next line identifies up to $BFFF; no operand, word or immediate pair in banks 1C0-1C7 gives $BF5D. Its only read flag is the dummy read after that RTS
    .byte $00
; data region $383F5E-$383FFF (other): bank 1C1 $BF5E-$BFFF: $00 fill after the last routine (RTS at $BF5C; $BF5D identified) to the end of the bank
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
    .byte $00,$00
