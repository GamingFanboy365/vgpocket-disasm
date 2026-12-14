; Paint -- bank $1C1, file $382000-$383FFF, CPU $A000-$BFFF
; code 6862 bytes, CPU data 426, graphics 0, untouched 1780
.segment "BANK_1C1"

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
    LDA $05BB                   ; A033
    BNE B1C1_A02F               ; A036
    JSR CheckPlayerContacts     ; A038
    LDA $0582                   ; A03B
    STA $0584                   ; A03E
    LDA $0581                   ; A041
    STA $0583                   ; A044
    LDA $05CC                   ; A047
    CMP #$01                    ; A04A
    BNE B1C1_A05B               ; A04C
    LDA $0580                   ; A04E
    CMP #$03                    ; A051
    BCS B1C1_A058               ; A053
    JMP ContinuePlayerMove      ; A055
B1C1_A058:
    JMP DispatchPlayerDirection ; A058
B1C1_A05B:
    LDA $0580                   ; A05B
    CMP #$07                    ; A05E
    BCS B1C1_A065               ; A060
    JMP ContinuePlayerMove      ; A062
B1C1_A065:
    JSR ApplyPushStep           ; A065
    LDA $059B                   ; A068
    BEQ B1C1_A070               ; A06B
    JMP DispatchPlayerDirection ; A06D
B1C1_A070:
    LDA #$01                    ; A070
    STA $05D9                   ; A072
    JSR CheckMazePainted        ; A075
    LDA PadHeld                 ; A078
    AND #$08                    ; A07A
    BEQ B1C1_A0FA               ; A07C
TryPlayerMoveUp:
; the two maze cells above the player (CheckPlayerCell at $0583/$0584); both open: StepPlayerUp and SetPlayerVelocityUp; else direction $0588 cleared, position kept, StopObjectY
    DEC $0584                   ; A07E
    DEC $0584                   ; A081
    JSR CheckPlayerCell         ; A084
    LDA $0585                   ; A087
    BEQ B1C1_A0DC               ; A08A
    LDA $0582                   ; A08C
    SEC                         ; A08F
    SBC #$02                    ; A090
    STA $0584                   ; A092
    DEC $0583                   ; A095
    JSR CheckPlayerCell         ; A098
    LDA $0585                   ; A09B
    BEQ B1C1_A0DC               ; A09E
    JSR StepPlayerUp            ; A0A0
SetPlayerVelocityUp:
; animation pointer $A027 in $0A00/$0A10,X, StopObjectX, Y speed -1 ($0920/$0930), -2 while pushed up ($05CC, $059B = 8)
    LDA #<B1C1_A027             ; A0A3
    STA $0A00,X                 ; A0A5
    LDA #>B1C1_A027             ; A0A8
    STA $0A10,X                 ; A0AA
    JSR StopObjectX             ; A0AD
    LDA $05CC                   ; A0B0
    BEQ B1C1_A0CC               ; A0B3
    LDA $059B                   ; A0B5
    CMP #$08                    ; A0B8
    BNE B1C1_A0CC               ; A0BA
    LDA #$00                    ; A0BC
    STA $0910,X                 ; A0BE
    LDA #$FE                    ; A0C1
    STA $0920,X                 ; A0C3
    LDA #$FF                    ; A0C6
    STA $0930,X                 ; A0C8
    RTS                         ; A0CB
B1C1_A0CC:
    LDA #$00                    ; A0CC
    STA $0910,X                 ; A0CE
    LDA #$FF                    ; A0D1
    STA $0920,X                 ; A0D3
    LDA #$FF                    ; A0D6
    STA $0930,X                 ; A0D8
    RTS                         ; A0DB
B1C1_A0DC:
    LDA $0588                   ; A0DC
    CMP #$08                    ; A0DF
    BNE B1C1_A0E8               ; A0E1
    LDA #$00                    ; A0E3
    STA $0588                   ; A0E5
B1C1_A0E8:
    LDA $0581                   ; A0E8
    STA $0583                   ; A0EB
    LDA $0582                   ; A0EE
    STA $0584                   ; A0F1
    JSR StopObjectY             ; A0F4
    JMP B1C1_A25B               ; A0F7
B1C1_A0FA:
    LDA PadHeld                 ; A0FA
    AND #$04                    ; A0FC
    BEQ B1C1_A174               ; A0FE
TryPlayerMoveDown:
; as TryPlayerMoveUp for the cells below, StepPlayerDown
    INC $0584                   ; A100
    JSR CheckPlayerCell         ; A103
    LDA $0585                   ; A106
    BEQ B1C1_A156               ; A109
    LDA $0582                   ; A10B
    STA $0584                   ; A10E
    INC $0584                   ; A111
    DEC $0583                   ; A114
    JSR CheckPlayerCell         ; A117
    LDA $0585                   ; A11A
    BEQ B1C1_A156               ; A11D
    JSR StepPlayerDown          ; A11F
SetPlayerVelocityDown:
; animation $A029, StopObjectX, Y speed +1 (+2 while pushed down)
    LDA #<B1C1_A029             ; A122
    STA $0A00,X                 ; A124
    LDA #>B1C1_A029             ; A127
    STA $0A10,X                 ; A129
    JSR StopObjectX             ; A12C
    LDA $05CC                   ; A12F
    BEQ B1C1_A146               ; A132
    LDA $059B                   ; A134
    CMP #$04                    ; A137
    BNE B1C1_A146               ; A139
    LDA #$02                    ; A13B
    STA $0920,X                 ; A13D
    LDA #$00                    ; A140
    STA $0930,X                 ; A142
    RTS                         ; A145
B1C1_A146:
    LDA #$00                    ; A146
    STA $0910,X                 ; A148
    LDA #$01                    ; A14B
    STA $0920,X                 ; A14D
    LDA #$00                    ; A150
    STA $0930,X                 ; A152
    RTS                         ; A155
B1C1_A156:
    LDA $0588                   ; A156
    CMP #$04                    ; A159
    BNE B1C1_A0E8               ; A15B
    LDA #$00                    ; A15D
    STA $0588                   ; A15F
    LDA $0581                   ; A162
    STA $0583                   ; A165
    LDA $0582                   ; A168
    STA $0584                   ; A16B
    JSR StopObjectY             ; A16E
    JMP B1C1_A25B               ; A171
B1C1_A174:
    LDA PadHeld                 ; A174
    AND #$02                    ; A176
    BEQ B1C1_A1E9               ; A178
TryPlayerMoveLeft:
; as TryPlayerMoveUp for the cells to the left, StepPlayerLeft
    DEC $0583                   ; A17A
    DEC $0583                   ; A17D
    JSR CheckPlayerCell         ; A180
    LDA $0585                   ; A183
    BEQ B1C1_A1CB               ; A186
    LDA $0582                   ; A188
    STA $0584                   ; A18B
    DEC $0584                   ; A18E
    JSR CheckPlayerCell         ; A191
    LDA $0585                   ; A194
    BEQ B1C1_A1CB               ; A197
    JSR StepPlayerLeft          ; A199
SetPlayerVelocityLeft:
; animation $A02B, StopObjectY, X speed -1 ($0950/$0960), -2 while pushed left
    LDA #<B1C1_A02B             ; A19C
    STA $0A00,X                 ; A19E
    LDA #>B1C1_A02B             ; A1A1
    STA $0A10,X                 ; A1A3
    JSR StopObjectY             ; A1A6
    LDA $05CC                   ; A1A9
    BEQ B1C1_A1C0               ; A1AC
    LDA $059B                   ; A1AE
    CMP #$02                    ; A1B1
    BNE B1C1_A1C0               ; A1B3
    LDA #$FE                    ; A1B5
    STA $0950,X                 ; A1B7
    LDA #$FF                    ; A1BA
    STA $0960,X                 ; A1BC
    RTS                         ; A1BF
B1C1_A1C0:
    LDA #$FF                    ; A1C0
    STA $0950,X                 ; A1C2
    LDA #$FF                    ; A1C5
    STA $0960,X                 ; A1C7
    RTS                         ; A1CA
B1C1_A1CB:
    LDA $0588                   ; A1CB
    CMP #$02                    ; A1CE
    BNE B1C1_A1D7               ; A1D0
    LDA #$00                    ; A1D2
    STA $0588                   ; A1D4
B1C1_A1D7:
    LDA $0581                   ; A1D7
    STA $0583                   ; A1DA
    LDA $0582                   ; A1DD
    STA $0584                   ; A1E0
    JSR StopObjectX             ; A1E3
    JMP B1C1_A25B               ; A1E6
B1C1_A1E9:
    LDA PadHeld                 ; A1E9
    AND #$01                    ; A1EB
    BEQ B1C1_A25B               ; A1ED
TryPlayerMoveRight:
; as TryPlayerMoveUp for the cells to the right, StepPlayerRight
    INC $0583                   ; A1EF
    JSR CheckPlayerCell         ; A1F2
    LDA $0585                   ; A1F5
    BEQ B1C1_A23D               ; A1F8
    LDA $0582                   ; A1FA
    STA $0584                   ; A1FD
    DEC $0584                   ; A200
    JSR CheckPlayerCell         ; A203
    LDA $0585                   ; A206
    BEQ B1C1_A23D               ; A209
    JSR StepPlayerRight         ; A20B
SetPlayerVelocityRight:
; animation $A02D, StopObjectY, X speed +1 (+2 while pushed right)
    LDA #<B1C1_A02D             ; A20E
    STA $0A00,X                 ; A210
    LDA #>B1C1_A02D             ; A213
    STA $0A10,X                 ; A215
    JSR StopObjectY             ; A218
    LDA $05CC                   ; A21B
    BEQ B1C1_A232               ; A21E
    LDA $059B                   ; A220
    CMP #$01                    ; A223
    BNE B1C1_A232               ; A225
    LDA #$02                    ; A227
    STA $0950,X                 ; A229
    LDA #$00                    ; A22C
    STA $0960,X                 ; A22E
    RTS                         ; A231
B1C1_A232:
    LDA #$01                    ; A232
    STA $0950,X                 ; A234
    LDA #$00                    ; A237
    STA $0960,X                 ; A239
    RTS                         ; A23C
B1C1_A23D:
    LDA $0588                   ; A23D
    CMP #$01                    ; A240
    BNE B1C1_A249               ; A242
    LDA #$00                    ; A244
    STA $0588                   ; A246
B1C1_A249:
    LDA $0581                   ; A249
    STA $0583                   ; A24C
    LDA $0582                   ; A24F
    STA $0584                   ; A252
    JSR StopObjectX             ; A255
    JMP B1C1_A25B               ; A258
B1C1_A25B:
    JSR DispatchPlayerDirection ; A25B
    RTS                         ; A25E
B1C1_A25F:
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
    LDA $058F                   ; A273
    CMP #$05                    ; A276
    BCC B1C1_A29E               ; A278
    LDA #$00                    ; A27A
    STA $0910,X                 ; A27C
    LDA #$FE                    ; A27F
    STA $0920,X                 ; A281
    LDA #$FF                    ; A284
    STA $0930,X                 ; A286
    LDA EVTYPosiL,X             ; A289
    CMP #$50                    ; A28C
    BNE B1C1_A29E               ; A28E
    LDA $0591                   ; A290
    SEC                         ; A293
    SBC #$03                    ; A294
    STA $0591                   ; A296
    LDA #$01                    ; A299
    JSR SetObjectAction         ; A29B
B1C1_A29E:
    RTS                         ; A29E
B1C1_A29F:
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
    LDA $05BB                   ; A2B3
    BNE B1C1_A2AF               ; A2B6
    LDA $0591                   ; A2B8
    STA $0593                   ; A2BB
    LDA $0590                   ; A2BE
    STA $0592                   ; A2C1
    LDA $0596                   ; A2C4
    CMP #$07                    ; A2C7
    BCS B1C1_A2CE               ; A2C9
    JMP ContinueEnemy1Move      ; A2CB
B1C1_A2CE:
    LDA $059B                   ; A2CE
    BEQ B1C1_A31E               ; A2D1
    LDA $0591                   ; A2D3
    CMP $0582                   ; A2D6
    BCS B1C1_A2E9               ; A2D9
    LDA $0582                   ; A2DB
    SEC                         ; A2DE
    SBC $0591                   ; A2DF
    CMP #$02                    ; A2E2
    BCS B1C1_A31E               ; A2E4
    JMP B1C1_A2F4               ; A2E6
B1C1_A2E9:
    LDA $0591                   ; A2E9
    SEC                         ; A2EC
    SBC $0582                   ; A2ED
    CMP #$02                    ; A2F0
    BCS B1C1_A31E               ; A2F2
B1C1_A2F4:
    LDA $0590                   ; A2F4
    CMP $0581                   ; A2F7
    BCS B1C1_A30A               ; A2FA
    LDA $0581                   ; A2FC
    SEC                         ; A2FF
    SBC $0590                   ; A300
    CMP #$02                    ; A303
    BCS B1C1_A31E               ; A305
    JMP B1C1_A315               ; A307
B1C1_A30A:
    LDA $0590                   ; A30A
    SEC                         ; A30D
    SBC $0581                   ; A30E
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
    STA $059A                   ; A323
B1C1_A326:
    JMP TryNextEnemy1Direction  ; A326
TryEnemy1MoveUp:
; the two cells above enemy 1 ($0590/$0591) with ReadEnemy1TestCell; both open: StepEnemy1Up and SetEnemy1VelocityUp; a blocked cell goes to TryNextEnemy1Direction
    LDA $0591                   ; A329
    SEC                         ; A32C
    SBC #$02                    ; A32D
    STA $0593                   ; A32F
    JSR ReadEnemy1TestCell      ; A332
    LDA $0585                   ; A335
    BEQ B1C1_A326               ; A338
    LDA $0591                   ; A33A
    SEC                         ; A33D
    SBC #$02                    ; A33E
    STA $0593                   ; A340
    DEC $0592                   ; A343
    JSR ReadEnemy1TestCell      ; A346
    LDA $0585                   ; A349
    BEQ B1C1_A326               ; A34C
    JSR StepEnemy1Up            ; A34E
SetEnemy1VelocityUp:
; animation $A2A7, StopObjectX, Y speed -1
    LDA #<B1C1_A2A7             ; A351
    STA $0A00,X                 ; A353
    LDA #>B1C1_A2A7             ; A356
    STA $0A10,X                 ; A358
    JSR StopObjectX             ; A35B
    LDA #$00                    ; A35E
    STA $0910,X                 ; A360
    LDA #$FF                    ; A363
    STA $0920,X                 ; A365
    LDA #$FF                    ; A368
    STA $0930,X                 ; A36A
    RTS                         ; A36D
TryEnemy1MoveDown:
; as TryEnemy1MoveUp for the cells below, StepEnemy1Down
    LDA $0591                   ; A36E
    STA $0593                   ; A371
    LDA $0590                   ; A374
    STA $0592                   ; A377
    INC $0593                   ; A37A
    JSR ReadEnemy1TestCell      ; A37D
    LDA $0585                   ; A380
    BEQ B1C1_A326               ; A383
    LDA $0591                   ; A385
    STA $0593                   ; A388
    INC $0593                   ; A38B
    DEC $0592                   ; A38E
    JSR ReadEnemy1TestCell      ; A391
    LDA $0585                   ; A394
    BEQ B1C1_A326               ; A397
    JSR StepEnemy1Down          ; A399
SetEnemy1VelocityDown:
; animation $A2A9, StopObjectX, Y speed +1 ($0910 is not cleared here)
    LDA #<B1C1_A2A9             ; A39C
    STA $0A00,X                 ; A39E
    LDA #>B1C1_A2A9             ; A3A1
    STA $0A10,X                 ; A3A3
    JSR StopObjectX             ; A3A6
    LDA #$01                    ; A3A9
    STA $0920,X                 ; A3AB
    LDA #$00                    ; A3AE
    STA $0930,X                 ; A3B0
    RTS                         ; A3B3
TryEnemy1MoveLeft:
; as TryEnemy1MoveUp for the cells to the left, StepEnemy1Left
    LDA $0591                   ; A3B4
    STA $0593                   ; A3B7
    LDA $0590                   ; A3BA
    SEC                         ; A3BD
    SBC #$02                    ; A3BE
    STA $0592                   ; A3C0
    JSR ReadEnemy1TestCell      ; A3C3
    LDA $0585                   ; A3C6
    BEQ B1C1_A3F7               ; A3C9
    LDA $0591                   ; A3CB
    STA $0593                   ; A3CE
    DEC $0593                   ; A3D1
    JSR ReadEnemy1TestCell      ; A3D4
    LDA $0585                   ; A3D7
    BEQ B1C1_A3F7               ; A3DA
    JSR StepEnemy1Left          ; A3DC
SetEnemy1VelocityLeft:
; animation pointer, StopObjectY, X speed -1
    LDA #<B1C1_A2AB             ; A3DF
    STA $0A00,X                 ; A3E1
    LDA #>B1C1_A2AB             ; A3E4
    STA $0A10,X                 ; A3E6
    JSR StopObjectY             ; A3E9
    LDA #$FF                    ; A3EC
    STA $0950,X                 ; A3EE
    LDA #$FF                    ; A3F1
    STA $0960,X                 ; A3F3
    RTS                         ; A3F6
B1C1_A3F7:
    JMP TryNextEnemy1Direction  ; A3F7
TryEnemy1MoveRight:
; as TryEnemy1MoveUp for the cells to the right, StepEnemy1Right
    LDA $0591                   ; A3FA
    STA $0593                   ; A3FD
    LDA $0590                   ; A400
    STA $0592                   ; A403
    INC $0592                   ; A406
    JSR ReadEnemy1TestCell      ; A409
    LDA $0585                   ; A40C
    BEQ B1C1_A3F7               ; A40F
    LDA $0591                   ; A411
    STA $0593                   ; A414
    DEC $0593                   ; A417
    JSR ReadEnemy1TestCell      ; A41A
    LDA $0585                   ; A41D
    BEQ B1C1_A3F7               ; A420
    JSR StepEnemy1Right         ; A422
SetEnemy1VelocityRight:
; animation pointer, StopObjectY, X speed +1
    LDA #<B1C1_A2AD             ; A425
    STA $0A00,X                 ; A427
    LDA #>B1C1_A2AD             ; A42A
    STA $0A10,X                 ; A42C
    JSR StopObjectY             ; A42F
    LDA #$01                    ; A432
    STA $0950,X                 ; A434
    LDA #$00                    ; A437
    STA $0960,X                 ; A439
    RTS                         ; A43C
    .byte $20,$F7,$B7,$60
B1C1_A441:
; data region $382441-$382449 (table): bank 1C1: object action record at $A441 (type 1): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B1C1_A451             ; A441
    .byte $10,$01,$00,$00,$00,$00,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
B1C1_A451:
; data region $382451-$382474 (code): bank 1C1 $A451-$A475: run handler $A451 of object action record $A441 (type 1, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    .byte $AD,$BB,$05,$D0,$1E,$A9,$00,$8D,$8F,$05,$A9,$68,$9D,$40,$08,$A9
    .byte $0D,$8D,$91,$05,$A9,$70,$9D,$70,$08,$A9,$0E,$8D,$90,$05,$A9,$00
    .byte $20,$FE,$B7,$60
B1C1_A475:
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
    LDA $058F                   ; A489
    CMP #$05                    ; A48C
    BCC B1C1_A4B4               ; A48E
    LDA #$00                    ; A490
    STA $0910,X                 ; A492
    LDA #$FE                    ; A495
    STA $0920,X                 ; A497
    LDA #$FF                    ; A49A
    STA $0930,X                 ; A49C
    LDA EVTYPosiL,X             ; A49F
    CMP #$50                    ; A4A2
    BNE B1C1_A4B4               ; A4A4
    LDA $05A1                   ; A4A6
    SEC                         ; A4A9
    SBC #$03                    ; A4AA
    STA $05A1                   ; A4AC
    LDA #$01                    ; A4AF
    JSR SetObjectAction         ; A4B1
B1C1_A4B4:
    RTS                         ; A4B4
B1C1_A4B5:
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
    LDA $05BB                   ; A4C9
    BNE B1C1_A4C5               ; A4CC
    LDA $05A1                   ; A4CE
    STA $05A4                   ; A4D1
    LDA $05A0                   ; A4D4
    STA $05A3                   ; A4D7
    LDA $059C                   ; A4DA
    CMP #$07                    ; A4DD
    BCS B1C1_A4E4               ; A4DF
    JMP ContinueEnemy2Move      ; A4E1
B1C1_A4E4:
    LDA $059B                   ; A4E4
    BEQ B1C1_A534               ; A4E7
    LDA $05A1                   ; A4E9
    CMP $0582                   ; A4EC
    BCS B1C1_A4FF               ; A4EF
    LDA $0582                   ; A4F1
    SEC                         ; A4F4
    SBC $05A1                   ; A4F5
    CMP #$02                    ; A4F8
    BCS B1C1_A534               ; A4FA
    JMP B1C1_A50A               ; A4FC
B1C1_A4FF:
    LDA $05A1                   ; A4FF
    SEC                         ; A502
    SBC $0582                   ; A503
    CMP #$02                    ; A506
    BCS B1C1_A534               ; A508
B1C1_A50A:
    LDA $05A0                   ; A50A
    .byte $CD,$81,$05,$B0,$0E,$AD,$81,$05,$38,$ED,$A0,$05,$C9,$02,$B0,$17
    .byte $4C,$2B,$A5,$AD,$A0,$05,$38,$ED,$81,$05,$C9,$02,$B0,$09,$20,$20
    .byte $B8,$A9,$02,$20,$FE,$B7,$60
B1C1_A534:
    JSR ListEnemy2Directions    ; A534
    LDA #$00                    ; A537
    STA $05A2                   ; A539
B1C1_A53C:
    JMP TryNextEnemy2Direction  ; A53C
TryEnemy2MoveUp:
; the two cells above enemy 2 ($05A0/$05A1) with ReadEnemy2TestCell; both open: StepEnemy2Up and SetEnemy2VelocityUp; a blocked cell goes to TryNextEnemy2Direction
    LDA $05A1                   ; A53F
    SEC                         ; A542
    SBC #$02                    ; A543
    STA $05A4                   ; A545
    JSR ReadEnemy2TestCell      ; A548
    LDA $0585                   ; A54B
    BEQ B1C1_A53C               ; A54E
    LDA $05A1                   ; A550
    SEC                         ; A553
    SBC #$02                    ; A554
    STA $05A4                   ; A556
    DEC $05A3                   ; A559
    JSR ReadEnemy2TestCell      ; A55C
    LDA $0585                   ; A55F
    BEQ B1C1_A53C               ; A562
    JSR StepEnemy2Up            ; A564
SetEnemy2VelocityUp:
; animation $A4BD, StopObjectX, Y speed -1
    LDA #<B1C1_A4BD             ; A567
    STA $0A00,X                 ; A569
    LDA #>B1C1_A4BD             ; A56C
    STA $0A10,X                 ; A56E
    JSR StopObjectX             ; A571
    LDA #$00                    ; A574
    STA $0910,X                 ; A576
    LDA #$FF                    ; A579
    STA $0920,X                 ; A57B
    LDA #$FF                    ; A57E
    STA $0930,X                 ; A580
    RTS                         ; A583
TryEnemy2MoveDown:
; as TryEnemy2MoveUp for the cells below, StepEnemy2Down
    LDA $05A1                   ; A584
    STA $05A4                   ; A587
    LDA $05A0                   ; A58A
    STA $05A3                   ; A58D
    INC $05A4                   ; A590
    JSR ReadEnemy2TestCell      ; A593
    LDA $0585                   ; A596
    BEQ B1C1_A53C               ; A599
    LDA $05A1                   ; A59B
    STA $05A4                   ; A59E
    INC $05A4                   ; A5A1
    DEC $05A3                   ; A5A4
    JSR ReadEnemy2TestCell      ; A5A7
    LDA $0585                   ; A5AA
    BEQ B1C1_A53C               ; A5AD
    JSR StepEnemy2Down          ; A5AF
SetEnemy2VelocityDown:
; animation pointer, StopObjectX, Y speed +1
    LDA #<B1C1_A4BF             ; A5B2
    STA $0A00,X                 ; A5B4
    LDA #>B1C1_A4BF             ; A5B7
    STA $0A10,X                 ; A5B9
    JSR StopObjectX             ; A5BC
    LDA #$01                    ; A5BF
    STA $0920,X                 ; A5C1
    LDA #$00                    ; A5C4
    STA $0930,X                 ; A5C6
    RTS                         ; A5C9
TryEnemy2MoveLeft:
; as TryEnemy2MoveUp for the cells to the left, StepEnemy2Left
    LDA $05A1                   ; A5CA
    STA $05A4                   ; A5CD
    LDA $05A0                   ; A5D0
    SEC                         ; A5D3
    SBC #$02                    ; A5D4
    STA $05A3                   ; A5D6
    JSR ReadEnemy2TestCell      ; A5D9
    LDA $0585                   ; A5DC
    BEQ B1C1_A60D               ; A5DF
    LDA $05A1                   ; A5E1
    STA $05A4                   ; A5E4
    DEC $05A4                   ; A5E7
    JSR ReadEnemy2TestCell      ; A5EA
    LDA $0585                   ; A5ED
    BEQ B1C1_A60D               ; A5F0
    JSR StepEnemy2Left          ; A5F2
SetEnemy2VelocityLeft:
; animation pointer, StopObjectY, X speed -1
    LDA #<B1C1_A4C1             ; A5F5
    STA $0A00,X                 ; A5F7
    LDA #>B1C1_A4C1             ; A5FA
    STA $0A10,X                 ; A5FC
    JSR StopObjectY             ; A5FF
    LDA #$FF                    ; A602
    STA $0950,X                 ; A604
    LDA #$FF                    ; A607
    STA $0960,X                 ; A609
    RTS                         ; A60C
B1C1_A60D:
    JMP TryNextEnemy2Direction  ; A60D
TryEnemy2MoveRight:
; as TryEnemy2MoveUp for the cells to the right, StepEnemy2Right
    LDA $05A1                   ; A610
    STA $05A4                   ; A613
    LDA $05A0                   ; A616
    STA $05A3                   ; A619
    INC $05A3                   ; A61C
    JSR ReadEnemy2TestCell      ; A61F
    LDA $0585                   ; A622
    BEQ B1C1_A60D               ; A625
    LDA $05A1                   ; A627
    STA $05A4                   ; A62A
    DEC $05A4                   ; A62D
    JSR ReadEnemy2TestCell      ; A630
    LDA $0585                   ; A633
    BEQ B1C1_A60D               ; A636
    JSR StepEnemy2Right         ; A638
SetEnemy2VelocityRight:
; animation pointer, StopObjectY, X speed +1
    LDA #<B1C1_A4C3             ; A63B
    STA $0A00,X                 ; A63D
    LDA #>B1C1_A4C3             ; A640
    STA $0A10,X                 ; A642
    JSR StopObjectY             ; A645
    LDA #$01                    ; A648
    STA $0950,X                 ; A64A
    LDA #$00                    ; A64D
    STA $0960,X                 ; A64F
    RTS                         ; A652
    .byte $20,$F7,$B7,$60
B1C1_A657:
; data region $382657-$38265F (table): bank 1C1: object action record at $A657 (type 2): run handler word (to $0A20/$0A30), frame delay, frame count 1 (to $0900), then the frame list from +8 read by EVTActFun
    .addr B1C1_A667             ; A657
    .byte $10,$01,$00,$00,$00,$00,$10,$11,$12,$13,$14,$15,$16,$17
B1C1_A667:
; data region $382667-$38268A (code): bank 1C1 $A667-$A68B: run handler $A667 of object action record $A657 (type 2, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    .byte $AD,$BB,$05,$D0,$1E,$A9,$00,$8D,$8F,$05,$A9,$68,$9D,$40,$08,$A9
    .byte $0D,$8D,$A1,$05,$A9,$A0,$9D,$70,$08,$A9,$14,$8D,$A0,$05,$A9,$00
    .byte $20,$FE,$B7,$60
B1C1_A68B:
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
    LDA $05BB                   ; A6A0
    BNE B1C1_A69C               ; A6A3
    LDA $0AD0,X                 ; A6A5
    BEQ B1C1_A6CF               ; A6A8
    LDA #$00                    ; A6AA
    STA $0910,X                 ; A6AC
    LDA #$02                    ; A6AF
    STA $0920,X                 ; A6B1
    LDA #$00                    ; A6B4
    STA $0930,X                 ; A6B6
    LDA EVTYPosiL,X             ; A6B9
    CMP #$90                    ; A6BC
    BCC B1C1_A6CF               ; A6BE
    LDA #$00                    ; A6C0
    STA $0AD0,X                 ; A6C2
    LDA #$02                    ; A6C5
    STA $05CC                   ; A6C7
    LDA #$01                    ; A6CA
    JSR SetObjectAction         ; A6CC
B1C1_A6CF:
    RTS                         ; A6CF
B1C1_A6D0:
    .addr B1C1_A6DD             ; A6D0
    .byte $10,$01,$00,$00,$00,$00,$19
B1C1_A6D9:
    JSR StopObjectMotion        ; A6D9
    RTS                         ; A6DC
B1C1_A6DD:
    LDA $05BB                   ; A6DD
    BNE B1C1_A6D9               ; A6E0
    LDA $0AD0,X                 ; A6E2
    BEQ B1C1_A70C               ; A6E5
    LDA #$00                    ; A6E7
    STA $0910,X                 ; A6E9
    LDA #$FE                    ; A6EC
    STA $0920,X                 ; A6EE
    LDA #$FF                    ; A6F1
    STA $0930,X                 ; A6F3
    LDA EVTYPosiL,X             ; A6F6
    CMP #$42                    ; A6F9
    BCS B1C1_A6CF               ; A6FB
    LDA #$02                    ; A6FD
    STA $05CC                   ; A6FF
    LDA #$00                    ; A702
    STA $0AD0,X                 ; A704
    LDA #$00                    ; A707
    JSR SetObjectAction         ; A709
B1C1_A70C:
    RTS                         ; A70C
B1C1_A70D:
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
    LDA $05BB                   ; A722
    BNE B1C1_A71E               ; A725
    LDA $0AD0,X                 ; A727
    BEQ B1C1_A751               ; A72A
    LDA #$00                    ; A72C
    STA $0940,X                 ; A72E
    LDA #$02                    ; A731
    STA $0950,X                 ; A733
    LDA #$00                    ; A736
    STA $0960,X                 ; A738
    LDA EVTXPosiL,X             ; A73B
    CMP #$B8                    ; A73E
    BCC B1C1_A751               ; A740
    LDA #$02                    ; A742
    STA $05CC                   ; A744
    LDA #$00                    ; A747
    STA $0AD0,X                 ; A749
    LDA #$01                    ; A74C
    JSR SetObjectAction         ; A74E
B1C1_A751:
    RTS                         ; A751
B1C1_A752:
    .addr B1C1_A75F             ; A752
    .byte $10,$01,$00,$00,$00,$00,$1B
; data region $38275B-$38278E (code): bank 1C1 $A75B-$A78F: run handler $A75F of object action record $A752 (type 4, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    .byte $20,$F7,$B7,$60
B1C1_A75F:
    .byte $AD,$BB,$05,$D0,$F7,$BD,$D0,$0A,$F0,$25,$A9,$00,$9D,$40,$09,$A9
    .byte $FE,$9D,$50,$09,$A9,$FF,$9D,$60,$09,$BD,$70,$08,$C9,$6A,$B0,$0F
    .byte $A9,$02,$8D,$CC,$05,$A9,$00,$9D,$D0,$0A,$A9,$00,$20,$FE,$B7,$60
B1C1_A78F:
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
    LDA $05A5                   ; A7A2
    CMP #$30                    ; A7A5
    BCC B1C1_A7B1               ; A7A7
    JSR PlaceEraserObject       ; A7A9
    LDA #$01                    ; A7AC
    JSR SetObjectAction         ; A7AE
B1C1_A7B1:
    RTS                         ; A7B1
B1C1_A7B2:
    .addr B1C1_A7C0             ; A7B2
    .byte $10,$02,$00,$00,$00,$00,$1D,$1E
B1C1_A7BC:
    JSR StopObjectMotion        ; A7BC
    RTS                         ; A7BF
B1C1_A7C0:
    LDA $05BB                   ; A7C0
    BNE B1C1_A7BC               ; A7C3
    LDA $09E0,X                 ; A7C5
    AND #$40                    ; A7C8
    BEQ B1C1_A7D5               ; A7CA
    JSR AwardCatchBonus         ; A7CC
    LDA #$02                    ; A7CF
    JSR SetObjectAction         ; A7D1
    RTS                         ; A7D4
B1C1_A7D5:
    JSR StepEraserObject        ; A7D5
    LDA $0AD0,X                 ; A7D8
    AND #$04                    ; A7DB
    BEQ B1C1_A7FA               ; A7DD
    LDA $05AA                   ; A7DF
    BEQ B1C1_A860               ; A7E2
    JSR StopObjectX             ; A7E4
    LDA #$80                    ; A7E7
    STA $0910,X                 ; A7E9
    LDA #$00                    ; A7EC
    STA $0920,X                 ; A7EE
    LDA #$00                    ; A7F1
    STA $0930,X                 ; A7F3
    DEC $05AA                   ; A7F6
    RTS                         ; A7F9
B1C1_A7FA:
    LDA $0AD0,X                 ; A7FA
    AND #$08                    ; A7FD
    BEQ B1C1_A81C               ; A7FF
    LDA $05AA                   ; A801
    BEQ B1C1_A860               ; A804
    JSR StopObjectX             ; A806
    LDA #$80                    ; A809
    STA $0910,X                 ; A80B
    LDA #$FF                    ; A80E
    STA $0920,X                 ; A810
    LDA #$FF                    ; A813
    STA $0930,X                 ; A815
    DEC $05AA                   ; A818
    RTS                         ; A81B
B1C1_A81C:
    LDA $0AD0,X                 ; A81C
    AND #$02                    ; A81F
    BEQ B1C1_A83E               ; A821
    LDA $05AA                   ; A823
    BEQ B1C1_A860               ; A826
    JSR StopObjectY             ; A828
    LDA #$80                    ; A82B
    STA $0940,X                 ; A82D
    LDA #$FF                    ; A830
    STA $0950,X                 ; A832
    LDA #$FF                    ; A835
    STA $0960,X                 ; A837
    DEC $05AA                   ; A83A
    RTS                         ; A83D
B1C1_A83E:
    LDA $0AD0,X                 ; A83E
    AND #$01                    ; A841
    BEQ B1C1_A890               ; A843
    LDA $05AA                   ; A845
    BEQ B1C1_A860               ; A848
    JSR StopObjectY             ; A84A
    LDA #$80                    ; A84D
    STA $0940,X                 ; A84F
    LDA #$00                    ; A852
    STA $0950,X                 ; A854
    LDA #$00                    ; A857
    STA $0960,X                 ; A859
    DEC $05AA                   ; A85C
    RTS                         ; A85F
B1C1_A860:
    LDA $05AB                   ; A860
    BNE B1C1_A890               ; A863
    JSR StopObjectMotion        ; A865
    INC $05AB                   ; A868
    LDA $05A7                   ; A86B
    STA $0AD0,X                 ; A86E
    LDA $05A9                   ; A871
    STA $05AA                   ; A874
    LDA $05B0                   ; A877
    STA $05AC                   ; A87A
    LDA $05B1                   ; A87D
    STA $05AD                   ; A880
    LDA $05B4                   ; A883
    STA $05B6                   ; A886
    LDA $05B5                   ; A889
    STA $05B7                   ; A88C
    RTS                         ; A88F
B1C1_A890:
    JSR StopObjectMotion        ; A890
    LDA #$00                    ; A893
    STA $05AB                   ; A895
    LDA $05A6                   ; A898
    STA $0AD0,X                 ; A89B
    LDA $05A8                   ; A89E
    STA $05AA                   ; A8A1
    LDA $05AE                   ; A8A4
    STA $05AC                   ; A8A7
    LDA $05AF                   ; A8AA
    STA $05AD                   ; A8AD
    LDA $05B2                   ; A8B0
    STA $05B6                   ; A8B3
    LDA $05B3                   ; A8B6
    STA $05B7                   ; A8B9
    RTS                         ; A8BC
B1C1_A8BD:
    .addr B1C1_A8C8             ; A8BD
    .byte $10,$01,$00,$00,$00,$00,$1D,$1E
; data region $3828C7-$3828DA (code): bank 1C1 $A8C7-$A8DB: run handler $A8C8 of object action record $A8BD (type 5, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    .byte $60
B1C1_A8C8:
    .byte $AD,$BB,$05,$D0,$FA,$A9,$00,$8D,$A5,$05,$8D,$AB,$05,$A9,$00,$20
    .byte $FE,$B7,$60
B1C1_A8DB:
    .addr B1C1_A8DD             ; A8DB
B1C1_A8DD:
    .addr B1C1_A8DF             ; A8DD
B1C1_A8DF:
    .addr B1C1_A8E1             ; A8DF
B1C1_A8E1:
    .addr B1C1_A8EA             ; A8E1
    .byte $80,$01,$00,$00,$00,$00,$1C
B1C1_A8EA:
    LDA $3F                     ; A8EA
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
    LDA $08B0,X                 ; A901
    CMP #$FF                    ; A904
    BEQ B1C1_A90C               ; A906
    LDA #$80                    ; A908
    STA $3F                     ; A90A
B1C1_A90C:
    RTS                         ; A90C
B1C1_A90D:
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
    LDA $05BB                   ; A91E
    BEQ B1C1_A928               ; A921
    LDA #$01                    ; A923
    JSR SetObjectAction         ; A925
B1C1_A928:
    RTS                         ; A928
B1C1_A929:
    .addr B1C1_A93B             ; A929
    .byte $10,$01,$00,$00,$00,$00,$1F,$20,$21,$22,$23,$24,$25,$26,$27,$28
B1C1_A93B:
; data region $38293B-$382954 (code): bank 1C1 $A93B-$A955: run handler $A93B of object action record $A929 (type 7, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    .byte $AD,$BB,$05,$F0,$0F,$BD,$70,$09,$09,$10,$9D,$70,$09,$AD,$BC,$05
    .byte $9D,$F0,$08,$60,$A9,$00,$20,$FE,$B7,$60
B1C1_A955:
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
    LDA $05BB                   ; A966
    BEQ B1C1_A970               ; A969
    LDA #$01                    ; A96B
    JSR SetObjectAction         ; A96D
B1C1_A970:
    RTS                         ; A970
B1C1_A971:
    .addr B1C1_A983             ; A971
    .byte $10,$01,$00,$00,$00,$00,$1F,$20,$21,$22,$23,$24,$25,$26,$27,$28
B1C1_A983:
; data region $382983-$38299C (code): bank 1C1 $A983-$A99D: run handler $A983 of object action record $A971 (type 8, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    .byte $AD,$BB,$05,$F0,$0F,$BD,$70,$09,$09,$10,$9D,$70,$09,$AD,$BD,$05
    .byte $9D,$F0,$08,$60,$A9,$00,$20,$FE,$B7,$60
B1C1_A99D:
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
    LDA $05BB                   ; A9AE
    BEQ B1C1_A9B8               ; A9B1
    LDA #$01                    ; A9B3
    JSR SetObjectAction         ; A9B5
B1C1_A9B8:
    RTS                         ; A9B8
B1C1_A9B9:
    .addr B1C1_A9CB             ; A9B9
    .byte $10,$01,$00,$00,$00,$00,$1F,$20,$21,$22,$23,$24,$25,$26,$27,$28
B1C1_A9CB:
; data region $3829CB-$3829E4 (code): bank 1C1 $A9CB-$A9E5: run handler $A9CB of object action record $A9B9 (type 9, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    .byte $AD,$BB,$05,$F0,$0F,$BD,$70,$09,$09,$10,$9D,$70,$09,$AD,$BE,$05
    .byte $9D,$F0,$08,$60,$A9,$00,$20,$FE,$B7,$60
B1C1_A9E5:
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
    LDA $05BB                   ; A9F6
    BEQ B1C1_AA00               ; A9F9
    LDA #$01                    ; A9FB
    JSR SetObjectAction         ; A9FD
B1C1_AA00:
    RTS                         ; AA00
B1C1_AA01:
    .addr B1C1_AA13             ; AA01
    .byte $10,$01,$00,$00,$00,$00,$1F,$20,$21,$22,$23,$24,$25,$26,$27,$28
B1C1_AA13:
; data region $382A13-$382A2C (code): bank 1C1 $AA13-$AA2D: run handler $AA13 of object action record $AA01 (type 10, bank 1C1 object tables), called through JMP ($0004) in EVTRunFun
    .byte $AD,$BB,$05,$F0,$0F,$BD,$70,$09,$09,$10,$9D,$70,$09,$AD,$BF,$05
    .byte $9D,$F0,$08,$60,$A9,$00,$20,$FE,$B7,$60
B1C1_AA2D:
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
    LDA $05C8                   ; AA4D
    STA $08F0,X                 ; AA50
    RTS                         ; AA53
StepPlayerUp:
; player row $0582 - 1, direction $0588 = 8; at cell ($11, 2) wraps to row $1D
    LDA $0582                   ; AA54
    CMP #$02                    ; AA57
    BNE B1C1_AA91               ; AA59
    LDA $0581                   ; AA5B
    CMP #$11                    ; AA5E
    BNE B1C1_AA91               ; AA60
    LDA #$1B                    ; AA62
    STA $058A                   ; AA64
    LDA #$11                    ; AA67
    LDA $0589                   ; AA69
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
    STA $0582                   ; AA84
    LDA #$E8                    ; AA87
    STA EVTYPosiL,X             ; AA89
    LDA #$00                    ; AA8C
    STA $0850,X                 ; AA8E
B1C1_AA91:
    LDA #$00                    ; AA91
    STA $0580                   ; AA93
    STA $05D9                   ; AA96
    LDA $0582                   ; AA99
    STA $058A                   ; AA9C
    DEC $058A                   ; AA9F
    LDA $0581                   ; AAA2
    STA $0589                   ; AAA5
    DEC $0589                   ; AAA8
    DEC $0582                   ; AAAB
    STA $0584                   ; AAAE
    LDA #$08                    ; AAB1
    STA $0588                   ; AAB3
    RTS                         ; AAB6
StepPlayerDown:
; player row + 1, direction 4; at cell ($11, $1C) wraps to row 1
    LDA $0582                   ; AAB7
    CMP #$1C                    ; AABA
    BNE B1C1_AAF4               ; AABC
    LDA $0581                   ; AABE
    CMP #$11                    ; AAC1
    BNE B1C1_AAF4               ; AAC3
    LDA #$01                    ; AAC5
    STA $058A                   ; AAC7
    LDA #$11                    ; AACA
    LDA $0589                   ; AACC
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
    STA $0582                   ; AAE7
    LDA #$08                    ; AAEA
    STA EVTYPosiL,X             ; AAEC
    LDA #$00                    ; AAEF
    STA $0850,X                 ; AAF1
B1C1_AAF4:
    LDA #$00                    ; AAF4
    STA $0580                   ; AAF6
    STA $05D9                   ; AAF9
    LDA $0582                   ; AAFC
    STA $058A                   ; AAFF
    DEC $058A                   ; AB02
    LDA $0581                   ; AB05
    STA $0589                   ; AB08
    DEC $0589                   ; AB0B
    INC $0582                   ; AB0E
    STA $0584                   ; AB11
    LDA #$04                    ; AB14
    STA $0588                   ; AB16
    RTS                         ; AB19
StepPlayerLeft:
; player column $0581 - 1, direction 2; at cells (4, $0A) and (4, $17) wraps to column $1F
    LDA $0582                   ; AB1A
    CMP #$0A                    ; AB1D
    BNE B1C1_AB58               ; AB1F
    LDA $0581                   ; AB21
    CMP #$04                    ; AB24
    BNE B1C1_AB58               ; AB26
    LDA $5100                   ; AB28
    LDA #$02                    ; AB2B
    STA $03                     ; AB2D
    .byte $A9,$7A,$85,$02,$20,$0C,$B8,$A9,$3E,$18,$69,$00,$85,$00,$A9,$01
    .byte $69,$0C,$85,$01,$A0,$00,$A9,$02,$91,$00,$A9,$1F,$8D,$81,$05,$A9
    .byte $F8,$9D,$70,$08,$A9,$00,$9D,$80,$08
B1C1_AB58:
    LDA $0582                   ; AB58
    CMP #$17                    ; AB5B
    BNE B1C1_AB93               ; AB5D
    LDA $0581                   ; AB5F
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
    STA $0581                   ; AB86
    LDA #$F8                    ; AB89
    STA EVTXPosiL,X             ; AB8B
    LDA #$00                    ; AB8E
    STA $0880,X                 ; AB90
B1C1_AB93:
    LDA #$00                    ; AB93
    STA $0580                   ; AB95
    STA $05D9                   ; AB98
    LDA $0582                   ; AB9B
    STA $058A                   ; AB9E
    DEC $058A                   ; ABA1
    LDA $0581                   ; ABA4
    STA $0589                   ; ABA7
    DEC $0589                   ; ABAA
    DEC $0581                   ; ABAD
    STA $0583                   ; ABB0
    LDA #$02                    ; ABB3
    STA $0588                   ; ABB5
    RTS                         ; ABB8
StepPlayerRight:
; player column + 1, direction 1; at cells ($1E, $0A) and ($1E, $17) wraps to column 3
    LDA $0582                   ; ABB9
    CMP #$0A                    ; ABBC
    BNE B1C1_ABF4               ; ABBE
    LDA $0581                   ; ABC0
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
    STA $0581                   ; ABE7
    LDA #$18                    ; ABEA
    STA EVTXPosiL,X             ; ABEC
    LDA #$00                    ; ABEF
    STA $0880,X                 ; ABF1
B1C1_ABF4:
    LDA $0582                   ; ABF4
    CMP #$17                    ; ABF7
    BNE B1C1_AC2F               ; ABF9
    LDA $0581                   ; ABFB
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
    STA $0581                   ; AC22
    LDA #$18                    ; AC25
    STA EVTXPosiL,X             ; AC27
    LDA #$00                    ; AC2A
    STA $0880,X                 ; AC2C
B1C1_AC2F:
    LDA #$00                    ; AC2F
    STA $0580                   ; AC31
    STA $05D9                   ; AC34
    LDA $0582                   ; AC37
    STA $058A                   ; AC3A
    DEC $058A                   ; AC3D
    LDA $0581                   ; AC40
    STA $0589                   ; AC43
    DEC $0589                   ; AC46
    INC $0581                   ; AC49
    STA $0583                   ; AC4C
    LDA #$01                    ; AC4F
    STA $0588                   ; AC51
    RTS                         ; AC54
StepEnemy1Up:
; object at ($0590, $0591): row - 1, direction $0597 = 8; the wrap path is not decoded
    LDA $0591                   ; AC55
    CMP #$02                    ; AC58
    BNE B1C1_AC72               ; AC5A
    LDA $0590                   ; AC5C
    CMP #$11                    ; AC5F
    BNE B1C1_AC72               ; AC61
    LDA #$1C                    ; AC63
    STA $0591                   ; AC65
    LDA #$E0                    ; AC68
    STA EVTYPosiL,X             ; AC6A
    LDA #$00                    ; AC6D
    STA $0850,X                 ; AC6F
B1C1_AC72:
    LDA #$00                    ; AC72
    STA $0596                   ; AC74
    DEC $0591                   ; AC77
    LDA #$08                    ; AC7A
    STA $0597                   ; AC7C
    RTS                         ; AC7F
StepEnemy1Down:
; row $0591 + 1, direction 4
    LDA $0591                   ; AC80
    CMP #$1C                    ; AC83
    BNE B1C1_AC9D               ; AC85
    LDA $0590                   ; AC87
    CMP #$11                    ; AC8A
    BNE B1C1_AC9D               ; AC8C
    LDA #$02                    ; AC8E
    STA $0591                   ; AC90
    LDA #$10                    ; AC93
    STA EVTYPosiL,X             ; AC95
    LDA #$00                    ; AC98
    STA $0850,X                 ; AC9A
B1C1_AC9D:
    LDA #$00                    ; AC9D
    STA $0596                   ; AC9F
    INC $0591                   ; ACA2
    LDA #$04                    ; ACA5
    STA $0597                   ; ACA7
    RTS                         ; ACAA
StepEnemy1Left:
; column $0590 - 1, direction 2
    LDA $0591                   ; ACAB
    CMP #$0A                    ; ACAE
    BNE B1C1_ACC8               ; ACB0
    LDA $0590                   ; ACB2
    CMP #$04                    ; ACB5
    BNE B1C1_ACC8               ; ACB7
    LDA #$1E                    ; ACB9
    STA $0590                   ; ACBB
    LDA #$F0                    ; ACBE
    STA EVTXPosiL,X             ; ACC0
    LDA #$00                    ; ACC3
    STA $0880,X                 ; ACC5
B1C1_ACC8:
    LDA $0591                   ; ACC8
    CMP #$17                    ; ACCB
    BNE B1C1_ACE5               ; ACCD
    LDA $0590                   ; ACCF
    CMP #$04                    ; ACD2
    BNE B1C1_ACE5               ; ACD4
    LDA #$1E                    ; ACD6
    STA $0590                   ; ACD8
    LDA #$F0                    ; ACDB
    STA EVTXPosiL,X             ; ACDD
    LDA #$00                    ; ACE0
    STA $0880,X                 ; ACE2
B1C1_ACE5:
    LDA #$00                    ; ACE5
    STA $0596                   ; ACE7
    DEC $0590                   ; ACEA
    LDA #$02                    ; ACED
    STA $0597                   ; ACEF
    RTS                         ; ACF2
StepEnemy1Right:
; column $0590 + 1, direction 1
    LDA $0591                   ; ACF3
    CMP #$0A                    ; ACF6
    BNE B1C1_AD10               ; ACF8
    LDA $0590                   ; ACFA
    CMP #$1E                    ; ACFD
    BNE B1C1_AD10               ; ACFF
    LDA #$04                    ; AD01
    STA $0590                   ; AD03
    LDA #$20                    ; AD06
    STA EVTXPosiL,X             ; AD08
    LDA #$00                    ; AD0B
    STA $0880,X                 ; AD0D
B1C1_AD10:
    LDA $0591                   ; AD10
    CMP #$17                    ; AD13
    BNE B1C1_AD2D               ; AD15
    LDA $0590                   ; AD17
    CMP #$1E                    ; AD1A
    BNE B1C1_AD2D               ; AD1C
    LDA #$04                    ; AD1E
    STA $0590                   ; AD20
    LDA #$20                    ; AD23
    STA EVTXPosiL,X             ; AD25
    LDA #$00                    ; AD28
    STA $0880,X                 ; AD2A
B1C1_AD2D:
    LDA #$00                    ; AD2D
    STA $0596                   ; AD2F
    INC $0590                   ; AD32
    LDA #$01                    ; AD35
    STA $0597                   ; AD37
    RTS                         ; AD3A
StepEnemy2Up:
; object at ($05A0, $05A1): row - 1, direction $059D = 8
    LDA $05A1                   ; AD3B
    CMP #$02                    ; AD3E
    BNE B1C1_AD58               ; AD40
    LDA $05A0                   ; AD42
    CMP #$11                    ; AD45
    BNE B1C1_AD58               ; AD47
    LDA #$1C                    ; AD49
    STA $05A1                   ; AD4B
    LDA #$E0                    ; AD4E
    STA EVTYPosiL,X             ; AD50
    LDA #$00                    ; AD53
    STA $0850,X                 ; AD55
B1C1_AD58:
    LDA #$00                    ; AD58
    STA $059C                   ; AD5A
    DEC $05A1                   ; AD5D
    LDA #$08                    ; AD60
    STA $059D                   ; AD62
    RTS                         ; AD65
StepEnemy2Down:
; row $05A1 + 1, direction 4
    LDA $05A1                   ; AD66
    CMP #$1C                    ; AD69
    BNE B1C1_AD83               ; AD6B
    LDA $05A0                   ; AD6D
    CMP #$11                    ; AD70
    BNE B1C1_AD83               ; AD72
    LDA #$02                    ; AD74
    STA $05A1                   ; AD76
    LDA #$10                    ; AD79
    STA EVTYPosiL,X             ; AD7B
    LDA #$00                    ; AD7E
    STA $0850,X                 ; AD80
B1C1_AD83:
    LDA #$00                    ; AD83
    STA $059C                   ; AD85
    INC $05A1                   ; AD88
    LDA #$04                    ; AD8B
    STA $059D                   ; AD8D
    RTS                         ; AD90
StepEnemy2Left:
; column $05A0 - 1, direction 2
    LDA $05A1                   ; AD91
    CMP #$0A                    ; AD94
    BNE B1C1_ADAE               ; AD96
    LDA $05A0                   ; AD98
    CMP #$04                    ; AD9B
    BNE B1C1_ADAE               ; AD9D
    LDA #$1E                    ; AD9F
    STA $05A0                   ; ADA1
    LDA #$F0                    ; ADA4
    STA EVTXPosiL,X             ; ADA6
    LDA #$00                    ; ADA9
    STA $0880,X                 ; ADAB
B1C1_ADAE:
    LDA $05A1                   ; ADAE
    CMP #$17                    ; ADB1
    BNE B1C1_ADCB               ; ADB3
    LDA $05A0                   ; ADB5
    CMP #$04                    ; ADB8
    BNE B1C1_ADCB               ; ADBA
    LDA #$1E                    ; ADBC
    STA $05A0                   ; ADBE
    LDA #$F0                    ; ADC1
    STA EVTXPosiL,X             ; ADC3
    LDA #$00                    ; ADC6
    STA $0880,X                 ; ADC8
B1C1_ADCB:
    LDA #$00                    ; ADCB
    STA $059C                   ; ADCD
    DEC $05A0                   ; ADD0
    LDA #$02                    ; ADD3
    STA $059D                   ; ADD5
    RTS                         ; ADD8
StepEnemy2Right:
; column $05A0 + 1, direction 1
    LDA $05A1                   ; ADD9
    CMP #$0A                    ; ADDC
    BNE B1C1_ADF6               ; ADDE
    LDA $05A0                   ; ADE0
    CMP #$1E                    ; ADE3
    BNE B1C1_ADF6               ; ADE5
    LDA #$04                    ; ADE7
    STA $05A0                   ; ADE9
    LDA #$20                    ; ADEC
    STA EVTXPosiL,X             ; ADEE
    LDA #$00                    ; ADF1
    STA $0880,X                 ; ADF3
B1C1_ADF6:
    LDA $05A1                   ; ADF6
    CMP #$17                    ; ADF9
    BNE B1C1_AE13               ; ADFB
    LDA $05A0                   ; ADFD
    CMP #$1E                    ; AE00
    BNE B1C1_AE13               ; AE02
    LDA #$04                    ; AE04
    STA $05A0                   ; AE06
    LDA #$20                    ; AE09
    STA EVTXPosiL,X             ; AE0B
    LDA #$00                    ; AE0E
    STA $0880,X                 ; AE10
B1C1_AE13:
    LDA #$00                    ; AE13
    STA $059C                   ; AE15
    INC $05A0                   ; AE18
    LDA #$01                    ; AE1B
    STA $059D                   ; AE1D
    RTS                         ; AE20
ContinuePlayerMove:
; while the step count $0580 is below a cell (JMP from the player handler): AdvanceDrawCell at step 2, then by direction $0588 (8, 4, 2, 1) $0580 + 1 and the motion part of that direction's move path ($A0A3/$A122/$A19C/$A20E)
    LDA $0580                   ; AE21
    CMP #$02                    ; AE24
    BNE B1C1_AE2B               ; AE26
    JSR AdvanceDrawCell         ; AE28
B1C1_AE2B:
    LDA $0588                   ; AE2B
    AND #$08                    ; AE2E
    BEQ B1C1_AE38               ; AE30
    INC $0580                   ; AE32
    JMP SetPlayerVelocityUp     ; AE35
B1C1_AE38:
    LDA $0588                   ; AE38
    AND #$04                    ; AE3B
    BEQ B1C1_AE45               ; AE3D
    INC $0580                   ; AE3F
    JMP SetPlayerVelocityDown   ; AE42
B1C1_AE45:
    LDA $0588                   ; AE45
    AND #$02                    ; AE48
    BEQ B1C1_AE52               ; AE4A
    INC $0580                   ; AE4C
    JMP SetPlayerVelocityLeft   ; AE4F
B1C1_AE52:
    LDA $0588                   ; AE52
    AND #$01                    ; AE55
    BEQ B1C1_AE5F               ; AE57
    INC $0580                   ; AE59
    JMP SetPlayerVelocityRight  ; AE5C
B1C1_AE5F:
    RTS                         ; AE5F
ContinueEnemy1Move:
; while enemy 1's step count $0596 is below 7: by direction $0597 (8, 4, 2, 1) $0596 + 1 and the motion part of that direction's path ($A351/$A39C/$A3DF/$A425)
    LDA $0597                   ; AE60
    AND #$08                    ; AE63
    BEQ B1C1_AE6D               ; AE65
    INC $0596                   ; AE67
    JMP SetEnemy1VelocityUp     ; AE6A
B1C1_AE6D:
    LDA $0597                   ; AE6D
    AND #$04                    ; AE70
    BEQ B1C1_AE7A               ; AE72
    INC $0596                   ; AE74
    JMP SetEnemy1VelocityDown   ; AE77
B1C1_AE7A:
    LDA $0597                   ; AE7A
    AND #$02                    ; AE7D
    BEQ B1C1_AE87               ; AE7F
    INC $0596                   ; AE81
    JMP SetEnemy1VelocityLeft   ; AE84
B1C1_AE87:
    LDA $0597                   ; AE87
    AND #$01                    ; AE8A
    BEQ B1C1_AE94               ; AE8C
    INC $0596                   ; AE8E
    JMP SetEnemy1VelocityRight  ; AE91
B1C1_AE94:
    RTS                         ; AE94
ContinueEnemy2Move:
; while enemy 2's step count $059C is below 7: by direction $059D (8, 4, 2, 1) $059C + 1 and the motion part of that direction's path ($A567/$A5B2/$A5F5/$A63B)
    LDA $059D                   ; AE95
    AND #$08                    ; AE98
    BEQ B1C1_AEA2               ; AE9A
    INC $059C                   ; AE9C
    JMP SetEnemy2VelocityUp     ; AE9F
B1C1_AEA2:
    LDA $059D                   ; AEA2
    AND #$04                    ; AEA5
    BEQ B1C1_AEAF               ; AEA7
    INC $059C                   ; AEA9
    JMP SetEnemy2VelocityDown   ; AEAC
B1C1_AEAF:
    LDA $059D                   ; AEAF
    AND #$02                    ; AEB2
    BEQ B1C1_AEBC               ; AEB4
    INC $059C                   ; AEB6
    JMP SetEnemy2VelocityLeft   ; AEB9
B1C1_AEBC:
    LDA $059D                   ; AEBC
    AND #$01                    ; AEBF
    BEQ B1C1_AEC9               ; AEC1
    INC $059C                   ; AEC3
    JMP SetEnemy2VelocityRight  ; AEC6
B1C1_AEC9:
    RTS                         ; AEC9
DispatchPlayerDirection:
; jumps by direction bits $0588 (8, 4, 2, 1) to the four player move paths at $A07E/$A100/$A17A/$A1EF
    LDA $0588                   ; AECA
    AND #$08                    ; AECD
    BEQ B1C1_AED4               ; AECF
    JMP TryPlayerMoveUp         ; AED1
B1C1_AED4:
    LDA $0588                   ; AED4
    AND #$04                    ; AED7
    BEQ B1C1_AEDE               ; AED9
    JMP TryPlayerMoveDown       ; AEDB
B1C1_AEDE:
    LDA $0588                   ; AEDE
    AND #$02                    ; AEE1
    BEQ B1C1_AEE8               ; AEE3
    JMP TryPlayerMoveLeft       ; AEE5
B1C1_AEE8:
    LDA $0588                   ; AEE8
    AND #$01                    ; AEEB
    BEQ B1C1_AEF2               ; AEED
    JMP TryPlayerMoveRight      ; AEEF
B1C1_AEF2:
    RTS                         ; AEF2
B1C1_AEF3:
    LDA #$01                    ; AEF3
    JSR AddEnemy1Direction      ; AEF5
    JMP B1C1_AF5A               ; AEF8
    .byte $60
B1C1_AEFC:
    LDA $0582                   ; AEFC
    CMP #$0A                    ; AEFF
    BEQ B1C1_AF07               ; AF01
    CMP #$17                    ; AF03
    BNE B1C1_AF4D               ; AF05
B1C1_AF07:
    LDA $059B                   ; AF07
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
    STA $059A                   ; AF24
    LDA #$01                    ; AF27
    STA $05E4                   ; AF29
    LDA #$02                    ; AF2C
    STA $05E5                   ; AF2E
    LDA #$04                    ; AF31
    STA $05E6                   ; AF33
    LDA #$08                    ; AF36
    STA $05E7                   ; AF38
    JSR GetEnemy1Delta          ; AF3B
    LDA $0599                   ; AF3E
    BEQ B1C1_AEFC               ; AF41
    LDA $0598                   ; AF43
    BEQ B1C1_AFC1               ; AF46
    CMP $0599                   ; AF48
    BCS B1C1_AFC1               ; AF4B
B1C1_AF4D:
    LDA $0581                   ; AF4D
    CMP $0590                   ; AF50
    BCS B1C1_AEF3               ; AF53
    LDA #$02                    ; AF55
    JSR AddEnemy1Direction      ; AF57
B1C1_AF5A:
    LDA $0582                   ; AF5A
    CMP $0591                   ; AF5D
    BCS B1C1_AF68               ; AF60
    LDA #$08                    ; AF62
    JSR AddEnemy1Direction      ; AF64
    RTS                         ; AF67
B1C1_AF68:
    LDA #$04                    ; AF68
    JSR AddEnemy1Direction      ; AF6A
    RTS                         ; AF6D
B1C1_AF6E:
    LDA $059B                   ; AF6E
    BNE B1C1_AFA2               ; AF71
    JSR GetEnemy1Delta          ; AF73
    LDA $0598                   ; AF76
    CMP #$08                    ; AF79
    BCS B1C1_AFA2               ; AF7B
    LDA $0588                   ; AF7D
    CMP #$02                    ; AF80
    BNE B1C1_AF91               ; AF82
    LDA $05D2                   ; AF84
    BNE B1C1_AFA2               ; AF87
    LDA #$01                    ; AF89
    JSR AddEnemy1Direction      ; AF8B
    JMP B1C1_AF5A               ; AF8E
B1C1_AF91:
    CMP #$01                    ; AF91
    BNE B1C1_AFA2               ; AF93
    LDA $05D2                   ; AF95
    BEQ B1C1_AFA2               ; AF98
    LDA #$02                    ; AF9A
    JSR AddEnemy1Direction      ; AF9C
    JMP B1C1_AF5A               ; AF9F
B1C1_AFA2:
    LDY $059A                   ; AFA2
    LDA $05E2,Y                 ; AFA5
    CMP $0588                   ; AFA8
    BEQ B1C1_AFB8               ; AFAB
    LDA $0581                   ; AFAD
    CMP #$04                    ; AFB0
    BEQ B1C1_AFB8               ; AFB2
    CMP #$1E                    ; AFB4
    BNE B1C1_AF4D               ; AFB6
B1C1_AFB8:
    LDA $0588                   ; AFB8
    JSR AddEnemy1Direction      ; AFBB
    JMP B1C1_AF5A               ; AFBE
B1C1_AFC1:
    LDA $0581                   ; AFC1
    CMP #$11                    ; AFC4
    BNE B1C1_B039               ; AFC6
    LDA $059B                   ; AFC8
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
    LDA $059B                   ; AFE3
    BNE B1C1_B017               ; AFE6
    JSR GetEnemy1Delta          ; AFE8
    LDA $0599                   ; AFEB
    CMP #$08                    ; AFEE
    BCS B1C1_B017               ; AFF0
    LDA $0588                   ; AFF2
    CMP #$08                    ; AFF5
    BNE B1C1_B006               ; AFF7
    LDA $05D3                   ; AFF9
    BNE B1C1_B017               ; AFFC
    LDA #$04                    ; AFFE
    JSR AddEnemy1Direction      ; B000
    JMP B1C1_B046               ; B003
B1C1_B006:
    CMP #$04                    ; B006
    BNE B1C1_B017               ; B008
    LDA $05D3                   ; B00A
    BEQ B1C1_B017               ; B00D
    LDA #$08                    ; B00F
    JSR AddEnemy1Direction      ; B011
    JMP B1C1_B046               ; B014
B1C1_B017:
    LDY $059A                   ; B017
    LDA $05E2,Y                 ; B01A
    CMP $0588                   ; B01D
    BEQ B1C1_B030               ; B020
    LDA $0582                   ; B022
    CMP #$02                    ; B025
    BEQ B1C1_B030               ; B027
    LDA $0582                   ; B029
    CMP #$1C                    ; B02C
    BNE B1C1_B039               ; B02E
B1C1_B030:
    LDA $0588                   ; B030
    JSR AddEnemy1Direction      ; B033
    JMP B1C1_B046               ; B036
B1C1_B039:
    LDA $0582                   ; B039
    CMP $0591                   ; B03C
    BCS B1C1_B05A               ; B03F
    LDA #$08                    ; B041
    JSR AddEnemy1Direction      ; B043
B1C1_B046:
    LDA $0581                   ; B046
    CMP $0590                   ; B049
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
    .byte $60
GetEnemy1Delta:
; |player - ($0590, $0591)| into $0598/$0599, signs in $05D2/$05D3
    LDA $0581                   ; B063
    CMP $0590                   ; B066
    BCS B1C1_B07D               ; B069
    LDA $0590                   ; B06B
    SEC                         ; B06E
    SBC $0581                   ; B06F
    STA $0598                   ; B072
    LDA #$01                    ; B075
    STA $05D2                   ; B077
    JMP B1C1_B08C               ; B07A
B1C1_B07D:
    LDA $0581                   ; B07D
    SEC                         ; B080
    SBC $0590                   ; B081
    STA $0598                   ; B084
    LDA #$00                    ; B087
    STA $05D2                   ; B089
B1C1_B08C:
    LDA $0582                   ; B08C
    CMP $0591                   ; B08F
    BCS B1C1_B0A4               ; B092
    LDA $0591                   ; B094
    SEC                         ; B097
    SBC $0582                   ; B098
    STA $0599                   ; B09B
    LDA #$01                    ; B09E
    STA $05D3                   ; B0A0
    RTS                         ; B0A3
B1C1_B0A4:
    LDA $0582                   ; B0A4
    SEC                         ; B0A7
    SBC $0591                   ; B0A8
    STA $0599                   ; B0AB
    LDA #$00                    ; B0AE
    STA $05D3                   ; B0B0
    RTS                         ; B0B3
TryNextEnemy1Direction:
; next entry of the direction list $05E2 (index $059A + 1): jumps to the cell test path for 8 ($A329), 4 ($A36E), 2 ($A3B4) or 1 ($A3FA), any other value to $A329; a blocked path jumps back here
    LDY $059A                   ; B0B4
    INC $059A                   ; B0B7
    LDA $05E2,Y                 ; B0BA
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
    LDY $05A2                   ; B0DC
    INC $05A2                   ; B0DF
    LDA $05EC,Y                 ; B0E2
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
    LDA $059B                   ; B104
    BNE B1C1_B151               ; B107
    LDA $09E0,X                 ; B109
    AND #$40                    ; B10C
    BEQ B1C1_B151               ; B10E
    LDA $09E0,X                 ; B110
    AND #$3F                    ; B113
    TAY                         ; B115
    LDA $09D0,Y                 ; B116
    AND #$0F                    ; B119
    CMP #$03                    ; B11B
    BNE B1C1_B152               ; B11D
    LDA $0588                   ; B11F
    CMP #$04                    ; B122
    BNE B1C1_B138               ; B124
    LDA EVTYPosiL,Y             ; B126
    CMP #$40                    ; B129
    BNE B1C1_B151               ; B12B
    LDA #$01                    ; B12D
    STA $0AD0,Y                 ; B12F
    LDA #$04                    ; B132
    STA $059B                   ; B134
    RTS                         ; B137
B1C1_B138:
    LDA $0588                   ; B138
    CMP #$08                    ; B13B
    BNE B1C1_B151               ; B13D
    LDA EVTYPosiL,Y             ; B13F
    CMP #$90                    ; B142
    BNE B1C1_B151               ; B144
    LDA #$01                    ; B146
    STA $0AD0,Y                 ; B148
    LDA #$08                    ; B14B
    STA $059B                   ; B14D
    RTS                         ; B150
B1C1_B151:
    RTS                         ; B151
B1C1_B152:
    CMP #$04                    ; B152
    BNE B1C1_B181               ; B154
    LDA $0588                   ; B156
    CMP #$02                    ; B159
    BNE B1C1_B16F               ; B15B
    LDA EVTXPosiL,Y             ; B15D
    CMP #$B8                    ; B160
    BNE B1C1_B151               ; B162
    LDA #$01                    ; B164
    STA $0AD0,Y                 ; B166
    LDA #$02                    ; B169
    .byte $8D,$9B,$05,$60
B1C1_B16F:
    LDA EVTXPosiL,Y             ; B16F
    CMP #$68                    ; B172
    BNE B1C1_B151               ; B174
    LDA #$01                    ; B176
    STA $0AD0,Y                 ; B178
    LDA #$01                    ; B17B
    STA $059B                   ; B17D
    RTS                         ; B180
B1C1_B181:
    CMP #$05                    ; B181
    BNE B1C1_B151               ; B183
    LDA $5100                   ; B185
    LDA #$02                    ; B188
    STA $05B8                   ; B18A
    LDA #$01                    ; B18D
    STA $05D8                   ; B18F
    LDA $05A5                   ; B192
    CMP #$30                    ; B195
    BCC B1C1_B19E               ; B197
    LDA #$00                    ; B199
    STA $05A5                   ; B19B
B1C1_B19E:
    RTS                         ; B19E
B1C1_B19F:
    LDA #$01                    ; B19F
    JSR AddEnemy2Direction      ; B1A1
    JMP B1C1_B205               ; B1A4
B1C1_B1A7:
    LDA $0582                   ; B1A7
    CMP #$0A                    ; B1AA
    BEQ B1C1_B1B2               ; B1AC
    CMP #$17                    ; B1AE
    BNE B1C1_B1F8               ; B1B0
B1C1_B1B2:
    LDA $059B                   ; B1B2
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
    STA $05A2                   ; B1CF
    LDA #$04                    ; B1D2
    STA $05EE                   ; B1D4
    LDA #$08                    ; B1D7
    STA $05EF                   ; B1D9
    LDA #$01                    ; B1DC
    STA $05F0                   ; B1DE
    LDA #$02                    ; B1E1
    STA $05F1                   ; B1E3
    JSR GetEnemy2Delta          ; B1E6
    LDA $059F                   ; B1E9
    BEQ B1C1_B1A7               ; B1EC
    LDA $059E                   ; B1EE
    BEQ B1C1_B26C               ; B1F1
    CMP $059F                   ; B1F3
    BCC B1C1_B26C               ; B1F6
B1C1_B1F8:
    LDA $0581                   ; B1F8
    CMP $05A0                   ; B1FB
    BCS B1C1_B19F               ; B1FE
    LDA #$02                    ; B200
    JSR AddEnemy2Direction      ; B202
B1C1_B205:
    LDA $0582                   ; B205
    CMP $05A1                   ; B208
    BCS B1C1_B213               ; B20B
    LDA #$08                    ; B20D
    JSR AddEnemy2Direction      ; B20F
    RTS                         ; B212
B1C1_B213:
    LDA #$04                    ; B213
    JSR AddEnemy2Direction      ; B215
    RTS                         ; B218
B1C1_B219:
    LDA $059B                   ; B219
    BNE B1C1_B24D               ; B21C
    JSR GetEnemy2Delta          ; B21E
    LDA $059E                   ; B221
    CMP #$08                    ; B224
    BCS B1C1_B24D               ; B226
    LDA $0588                   ; B228
    CMP #$02                    ; B22B
    BNE B1C1_B23C               ; B22D
    LDA $05D4                   ; B22F
    BNE B1C1_B24D               ; B232
    LDA #$01                    ; B234
    JSR AddEnemy2Direction      ; B236
    JMP B1C1_B205               ; B239
B1C1_B23C:
    CMP #$01                    ; B23C
    BNE B1C1_B24D               ; B23E
    LDA $05D4                   ; B240
    BEQ B1C1_B24D               ; B243
    LDA #$02                    ; B245
    JSR AddEnemy2Direction      ; B247
    JMP B1C1_B205               ; B24A
B1C1_B24D:
    LDY $05A2                   ; B24D
    LDA $05EC,Y                 ; B250
    CMP $0588                   ; B253
    BEQ B1C1_B263               ; B256
    LDA $0581                   ; B258
    CMP #$04                    ; B25B
    BEQ B1C1_B263               ; B25D
    CMP #$1E                    ; B25F
    BNE B1C1_B1F8               ; B261
B1C1_B263:
    LDA $0588                   ; B263
    JSR AddEnemy2Direction      ; B266
    JMP B1C1_B205               ; B269
B1C1_B26C:
    LDA $0581                   ; B26C
    CMP #$11                    ; B26F
    BNE B1C1_B2E4               ; B271
    LDA $059B                   ; B273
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
    LDA $059B                   ; B28E
    BNE B1C1_B2C2               ; B291
    JSR GetEnemy2Delta          ; B293
    LDA $059F                   ; B296
    CMP #$08                    ; B299
    BCS B1C1_B2C2               ; B29B
    LDA $0588                   ; B29D
    CMP #$08                    ; B2A0
    BNE B1C1_B2B1               ; B2A2
    LDA $05D5                   ; B2A4
    BNE B1C1_B2C2               ; B2A7
    LDA #$04                    ; B2A9
    JSR AddEnemy2Direction      ; B2AB
    JMP B1C1_B2F1               ; B2AE
B1C1_B2B1:
    CMP #$04                    ; B2B1
    BNE B1C1_B2C2               ; B2B3
    LDA $05D5                   ; B2B5
    BEQ B1C1_B2C2               ; B2B8
    LDA #$08                    ; B2BA
    JSR AddEnemy2Direction      ; B2BC
    JMP B1C1_B2F1               ; B2BF
B1C1_B2C2:
    LDY $05A2                   ; B2C2
    LDA $05EC,Y                 ; B2C5
    CMP $0588                   ; B2C8
    BEQ B1C1_B2DB               ; B2CB
    LDA $0582                   ; B2CD
    CMP #$02                    ; B2D0
    BEQ B1C1_B2DB               ; B2D2
    LDA $0582                   ; B2D4
    CMP #$1C                    ; B2D7
    BNE B1C1_B2E4               ; B2D9
B1C1_B2DB:
    LDA $0588                   ; B2DB
    JSR AddEnemy2Direction      ; B2DE
    JMP B1C1_B2F1               ; B2E1
B1C1_B2E4:
    LDA $0582                   ; B2E4
    CMP $05A1                   ; B2E7
    BCS B1C1_B305               ; B2EA
    LDA #$08                    ; B2EC
    JSR AddEnemy2Direction      ; B2EE
B1C1_B2F1:
    LDA $0581                   ; B2F1
    CMP $05A0                   ; B2F4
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
    .byte $60
GetEnemy2Delta:
; |player - ($05A0, $05A1)| into $059E/$059F, signs in $05D4/$05D5
    LDA $0581                   ; B30E
    CMP $05A0                   ; B311
    BCS B1C1_B328               ; B314
    LDA $05A0                   ; B316
    SEC                         ; B319
    SBC $0581                   ; B31A
    STA $059E                   ; B31D
    LDA #$01                    ; B320
    STA $05D4                   ; B322
    JMP B1C1_B337               ; B325
B1C1_B328:
    LDA $0581                   ; B328
    SEC                         ; B32B
    SBC $05A0                   ; B32C
    STA $059E                   ; B32F
    LDA #$00                    ; B332
    STA $05D4                   ; B334
B1C1_B337:
    LDA $0582                   ; B337
    CMP $05A1                   ; B33A
    BCS B1C1_B34F               ; B33D
    LDA $05A1                   ; B33F
    SEC                         ; B342
    SBC $0582                   ; B343
    STA $059F                   ; B346
    LDA #$01                    ; B349
    STA $05D5                   ; B34B
    RTS                         ; B34E
B1C1_B34F:
    LDA $0582                   ; B34F
    SEC                         ; B352
    SBC $05A1                   ; B353
    STA $059F                   ; B356
    LDA #$00                    ; B359
    STA $05D5                   ; B35B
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
    STA $05A6                   ; B37E
    STA $0AD0,X                 ; B381
    LDA B1C1_B3D9,Y             ; B384
    STA $05A8                   ; B387
    STA $05AA                   ; B38A
    LDA B1C1_B3DA,Y             ; B38D
    STA $05A7                   ; B390
    LDA B1C1_B3DB,Y             ; B393
    STA $05A9                   ; B396
    LDA B1C1_B3DC,Y             ; B399
    STA $05AF                   ; B39C
    STA $05AD                   ; B39F
    LDA B1C1_B3DD,Y             ; B3A2
    STA $05AE                   ; B3A5
    STA $05AC                   ; B3A8
    LDA B1C1_B3DE,Y             ; B3AB
    STA $05B1                   ; B3AE
    LDA B1C1_B3DF,Y             ; B3B1
    STA $05B0                   ; B3B4
    LDA B1C1_B3E0,Y             ; B3B7
    STA $05B3                   ; B3BA
    STA $05B7                   ; B3BD
    LDA B1C1_B3E1,Y             ; B3C0
    STA $05B2                   ; B3C3
    STA $05B6                   ; B3C6
    LDA B1C1_B3E2,Y             ; B3C9
    STA $05B5                   ; B3CC
    LDA B1C1_B3E3,Y             ; B3CF
    STA $05B4                   ; B3D2
    RTS                         ; B3D5
B1C1_B3D6:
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
    .byte $77,$00,$00
; data region $3833E6-$3833F3 (table): bank 1C1: start record 1 of PlaceEraserObject ($B35F, index 0-4 from CMP #$05 at $B366, 16 bytes each, bytes +0..+$0D read at $B36F-$B3CF)
    .byte $E8,$18,$04,$C0,$08,$C0,$00,$F8,$03,$B8,$00,$7C,$01,$FC,$00,$00
    .byte $28,$18,$04,$60,$08,$60,$00,$88,$01,$C8,$00,$44,$01,$04,$00,$00
; data region $383406-$383413 (table): bank 1C1: start record 3 of PlaceEraserObject ($B35F, index 0-4 from CMP #$05 at $B366, 16 bytes each, bytes +0..+$0D read at $B36F-$B3CF)
    .byte $48,$18,$01,$F0,$02,$F0,$00,$90,$00,$AC,$00,$68,$00,$77,$00,$00
    .byte $E8,$18,$04,$C0,$08,$C0,$00,$F8,$03,$B8,$00,$7C,$01,$FC,$00,$00
    .byte $48,$18,$01,$F0,$02,$F0,$00,$90,$00,$AC,$00,$68,$00,$77,$00,$00
DrawMazeBlock:
; the $0954 2 x 2 block at maze cell ($0589, $058A): row address from table $B468 plus column * 2
    LDA $058A                   ; B436
    ASL A                       ; B439
    TAY                         ; B43A
    LDA B1C1_B468,Y             ; B43B
    STA $03                     ; B43E
    LDA B1C1_B469,Y             ; B440
    STA $02                     ; B443
    LDA $0589                   ; B445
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
    .byte $00
B1C1_B469:
    .byte $00,$00,$40,$00,$80,$00,$C0,$01,$00,$01,$40,$01,$80,$01,$C0,$02
    .byte $00,$02,$40,$02,$80,$02,$C0,$03,$00,$03,$40,$03,$80,$03,$C0,$04
    .byte $00,$04,$40,$04,$80,$04,$C0,$05,$00,$05,$40,$05,$80,$05,$C0,$06
    .byte $00,$06,$40,$06,$80,$06,$C0,$07,$00,$07,$40,$07,$80,$07,$C0
StepEraserObject:
; when the low nibble of $05AA is 1: ErasePaintedCell, then moves its cell pointers $05AC/$05AD (by $40) and $05B6/$05B7 (by $20) one cell in direction $0AD0,X (8 up, 4 down, 2 left, 1 right)
    LDA $05AA                   ; B4A8
    AND #$0F                    ; B4AB
    CMP #$01                    ; B4AD
    BNE B1C1_B4DE               ; B4AF
    JSR ErasePaintedCell        ; B4B1
    LDA $0AD0,X                 ; B4B4
    AND #$08                    ; B4B7
    BEQ B1C1_B4DF               ; B4B9
    LDA $05AC                   ; B4BB
    SEC                         ; B4BE
    SBC #$40                    ; B4BF
    STA $05AC                   ; B4C1
    LDA $05AD                   ; B4C4
    SBC #$00                    ; B4C7
    STA $05AD                   ; B4C9
    LDA $05B6                   ; B4CC
    SEC                         ; B4CF
    SBC #$20                    ; B4D0
    STA $05B6                   ; B4D2
    LDA $05B7                   ; B4D5
    SBC #$00                    ; B4D8
    STA $05B7                   ; B4DA
    RTS                         ; B4DD
B1C1_B4DE:
    RTS                         ; B4DE
B1C1_B4DF:
    LDA $0AD0,X                 ; B4DF
    AND #$04                    ; B4E2
    BEQ B1C1_B509               ; B4E4
    LDA $05AC                   ; B4E6
    CLC                         ; B4E9
    ADC #$40                    ; B4EA
    STA $05AC                   ; B4EC
    LDA $05AD                   ; B4EF
    ADC #$00                    ; B4F2
    STA $05AD                   ; B4F4
    LDA $05B6                   ; B4F7
    CLC                         ; B4FA
    ADC #$20                    ; B4FB
    STA $05B6                   ; B4FD
    LDA $05B7                   ; B500
    ADC #$00                    ; B503
    STA $05B7                   ; B505
    RTS                         ; B508
B1C1_B509:
    LDA $0AD0,X                 ; B509
    AND #$02                    ; B50C
    BEQ B1C1_B533               ; B50E
    LDA $05AC                   ; B510
    SEC                         ; B513
    SBC #$02                    ; B514
    STA $05AC                   ; B516
    LDA $05AD                   ; B519
    SBC #$00                    ; B51C
    STA $05AD                   ; B51E
    LDA $05B6                   ; B521
    SEC                         ; B524
    SBC #$01                    ; B525
    STA $05B6                   ; B527
    LDA $05B7                   ; B52A
    SBC #$00                    ; B52D
    STA $05B7                   ; B52F
    RTS                         ; B532
B1C1_B533:
    LDA $0AD0,X                 ; B533
    AND #$01                    ; B536
    BEQ B1C1_B4DE               ; B538
    LDA $05AC                   ; B53A
    CLC                         ; B53D
    ADC #$02                    ; B53E
    STA $05AC                   ; B540
    LDA $05AD                   ; B543
    ADC #$00                    ; B546
    STA $05AD                   ; B548
    LDA $05B6                   ; B54B
    CLC                         ; B54E
    ADC #$01                    ; B54F
    STA $05B6                   ; B551
    LDA $05B7                   ; B554
    ADC #$00                    ; B557
    STA $05B7                   ; B559
    RTS                         ; B55C
ErasePaintedCell:
; cell at $0C00 + ($05B6): if 2 (painted) sets it back to 1, plus a neighbour chosen by the object's direction bits $0AD0,X
    LDA $05B6                   ; B55D
    STA $00                     ; B560
    LDA $05B7                   ; B562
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
    LDA $0AD0,X                 ; B582
    AND #$08                    ; B585
    BEQ B1C1_B592               ; B587
    LDY #$01                    ; B589
    LDA #$01                    ; B58B
    STA ($00),Y                 ; B58D
    JMP B1C1_B5D0               ; B58F
B1C1_B592:
    LDA $0AD0,X                 ; B592
    AND #$04                    ; B595
    BEQ B1C1_B5A2               ; B597
    LDY #$01                    ; B599
    LDA #$01                    ; B59B
    STA ($00),Y                 ; B59D
    JMP B1C1_B5D0               ; B59F
B1C1_B5A2:
    LDA $0AD0,X                 ; B5A2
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
    LDA $0AD0,X                 ; B5BF
    AND #$01                    ; B5C2
    BEQ B1C1_B5CF               ; B5C4
    LDY #$01                    ; B5C6
    LDA #$01                    ; B5C8
    STA ($00),Y                 ; B5CA
    JMP B1C1_B5D0               ; B5CC
B1C1_B5CF:
    RTS                         ; B5CF
B1C1_B5D0:
    LDA $05AC                   ; B5D0
    STA $02                     ; B5D3
    LDA $05AD                   ; B5D5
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
    LDA $0584                   ; B5EF
    STA $0595                   ; B5F2
    LDA $0583                   ; B5F5
    STA $0594                   ; B5F8
    JSR ReadMazeCell            ; B5FB
    LDA $0585                   ; B5FE
    BEQ B1C1_B5EE               ; B601
    LDA #$01                    ; B603
    STA $05CA                   ; B605
    LDA $058A                   ; B608
    STA $0595                   ; B60B
    LDA $0589                   ; B60E
    STA $0594                   ; B611
    JSR ReadMazeCell            ; B614
    LDA #$01                    ; B617
    STA $0585                   ; B619
    RTS                         ; B61C
ReadEnemy1TestCell:
; ReadMazeCell at ($0592, $0593)
    LDA $0593                   ; B61D
    STA $0595                   ; B620
    LDA $0592                   ; B623
    STA $0594                   ; B626
    JSR ReadMazeCell            ; B629
    RTS                         ; B62C
B1C1_B62D:
    LDA #$00                    ; B62D
    STA $0585                   ; B62F
    RTS                         ; B632
ReadEnemy2TestCell:
; ReadMazeCell at ($05A3, $05A4); $0585 = 0 (blocked) when that is enemy 1's cell ($0590, $0591)
    LDA $05A4                   ; B633
    CMP $0591                   ; B636
    BNE B1C1_B643               ; B639
    LDA $05A3                   ; B63B
    CMP $0590                   ; B63E
    BEQ B1C1_B62D               ; B641
B1C1_B643:
    LDA $05A4                   ; B643
    STA $0595                   ; B646
    LDA $05A3                   ; B649
    STA $0594                   ; B64C
    JSR ReadMazeCell            ; B64F
    RTS                         ; B652
ReadMazeCell:
; cell $0C00 + $0595 * 32 + $0594 into $0585; for object type 1 with $05CA set and a non-zero cell, writes 2 (painted)
    LDA $0595                   ; B653
    BEQ B1C1_B66F               ; B656
    LDA $0586                   ; B658
    CLC                         ; B65B
    ADC #$20                    ; B65C
    STA $0586                   ; B65E
    LDA $0587                   ; B661
    ADC #$00                    ; B664
    STA $0587                   ; B666
    DEC $0595                   ; B669
    JMP ReadMazeCell            ; B66C
B1C1_B66F:
    LDA $0586                   ; B66F
    CLC                         ; B672
    ADC $0594                   ; B673
    STA $0586                   ; B676
    LDA $0587                   ; B679
    ADC #$00                    ; B67C
    STA $0587                   ; B67E
    LDA $0586                   ; B681
    CLC                         ; B684
    ADC #$00                    ; B685
    STA $00                     ; B687
    LDA $0587                   ; B689
    ADC #$0C                    ; B68C
    STA $01                     ; B68E
    LDY #$00                    ; B690
    LDA ($00),Y                 ; B692
    STA $0585                   ; B694
    LDA $09D0,X                 ; B697
    CMP #$01                    ; B69A
    BNE B1C1_B6AC               ; B69C
    LDA $05CA                   ; B69E
    BEQ B1C1_B6AC               ; B6A1
    LDA $0585                   ; B6A3
    BEQ B1C1_B6AC               ; B6A6
    LDA #$02                    ; B6A8
    STA ($00),Y                 ; B6AA
B1C1_B6AC:
    LDA #$00                    ; B6AC
    STA $0587                   ; B6AE
    STA $0586                   ; B6B1
    RTS                         ; B6B4
DoubleBonusDigits:
; doubles the four decimal digits $05BC-$05BF with carries (via $05C0); 9999 when it overflows (the end is not decoded)
    LDA #$00                    ; B6B5
    STA $05C0                   ; B6B7
    LDA $05BF                   ; B6BA
    CMP #$05                    ; B6BD
    BCC B1C1_B6C6               ; B6BF
    LDA #$01                    ; B6C1
    STA $05C0                   ; B6C3
B1C1_B6C6:
    LDA $05BF                   ; B6C6
    CLC                         ; B6C9
    ADC $05BF                   ; B6CA
    STA $05BF                   ; B6CD
    LDA $05BE                   ; B6D0
    CMP #$05                    ; B6D3
    BCC B1C1_B6E0               ; B6D5
    LDA #$10                    ; B6D7
    CLC                         ; B6D9
    ADC $05C0                   ; B6DA
    STA $05C0                   ; B6DD
B1C1_B6E0:
    LDA $05BE                   ; B6E0
    CLC                         ; B6E3
    ADC $05BE                   ; B6E4
    STA $05BE                   ; B6E7
    LDA $05BD                   ; B6EA
    .byte $C9,$05,$90,$09,$A9,$20,$18,$6D,$C0,$05,$8D,$C0,$05,$AD,$BD,$05
    .byte $18,$6D,$BD,$05,$8D,$BD,$05,$AD,$BC,$05,$C9,$05,$90,$0F,$A9,$09
    .byte $8D,$BC,$05,$8D,$BD,$05,$8D,$BE,$05,$8D,$BF,$05,$60,$AD,$BC,$05
    .byte $18,$6D,$BC,$05,$8D,$BC,$05,$AD,$C0,$05,$29,$0F,$F0,$0C,$EE,$BE
    .byte $05,$AD,$BF,$05,$38,$E9,$0A,$8D,$BF,$05,$AD,$C0,$05,$29,$F0,$4A
    .byte $4A,$4A,$4A,$8D,$C0,$05,$F0,$48,$AD,$C0,$05,$C9,$03,$D0,$19,$AD
    .byte $BE,$05,$38,$E9,$0A,$8D,$BE,$05,$AD,$BD,$05,$38,$E9,$0A,$8D,$BD
    .byte $05,$EE,$BD,$05,$EE,$BC,$05,$60,$AD,$C0,$05,$C9,$02,$D0,$0D,$AD
    .byte $BD,$05,$38,$E9,$0A,$8D,$BD,$05,$EE,$BC,$05,$60,$AD,$C0,$05,$C9
    .byte $01,$D0,$0D,$AD,$BE,$05,$38,$E9,$0A,$8D,$BE,$05,$EE,$BD,$05,$60
    .byte $A9,$00,$8D,$C0,$05,$60
ApplyPushStep:
; when $05CC = 2: moves the player cell ($0581/$0582) one step in direction $059B and clears $059B and $05CC; else $05CC = 1 while $059B is set
    LDA $05CC                   ; B793
    CMP #$02                    ; B796
    BNE B1C1_B7EC               ; B798
    LDA $059B                   ; B79A
    CMP #$08                    ; B79D
    BNE B1C1_B7AD               ; B79F
    DEC $0582                   ; B7A1
    LDA $0582                   ; B7A4
    STA $0584                   ; B7A7
    JMP B1C1_B7E3               ; B7AA
B1C1_B7AD:
    LDA $059B                   ; B7AD
    CMP #$04                    ; B7B0
    BNE B1C1_B7C0               ; B7B2
    INC $0582                   ; B7B4
    LDA $0582                   ; B7B7
    STA $0584                   ; B7BA
    JMP B1C1_B7E3               ; B7BD
B1C1_B7C0:
    LDA $059B                   ; B7C0
    CMP #$02                    ; B7C3
    BNE B1C1_B7D3               ; B7C5
    DEC $0581                   ; B7C7
    LDA $0581                   ; B7CA
    STA $0583                   ; B7CD
    JMP B1C1_B7E3               ; B7D0
B1C1_B7D3:
    LDA $059B                   ; B7D3
    CMP #$01                    ; B7D6
    BNE B1C1_B7E3               ; B7D8
    INC $0581                   ; B7DA
    LDA $0581                   ; B7DD
    STA $0583                   ; B7E0
B1C1_B7E3:
    LDA #$00                    ; B7E3
    STA $059B                   ; B7E5
    STA $05CC                   ; B7E8
    RTS                         ; B7EB
B1C1_B7EC:
    LDA $059B                   ; B7EC
    BEQ B1C1_B7F6               ; B7EF
    LDA #$01                    ; B7F1
    STA $05CC                   ; B7F3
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
    STA $05BB                   ; B822
    LDA #$12                    ; B825
    STA $07CD                   ; B827
    LDA $05CD                   ; B82A
    BEQ B1C1_B832               ; B82D
    JSR DoubleBonusDigits       ; B82F
B1C1_B832:
    JSR AddBonusToScore         ; B832
    LDA #$01                    ; B835
    STA $05CD                   ; B837
    JSR DrawScore               ; B83A
    RTS                         ; B83D
CheckMazePainted:
; scans $0C00-$0EFF for a cell that is 1 (unpainted); returns at the first one found
    LDA $05B8                   ; B83E
    BNE B1C1_B87D               ; B841
    LDA #$00                    ; B843
    STA $05B9                   ; B845
    STA $05BA                   ; B848
B1C1_B84B:
    LDA $05B9                   ; B84B
    CLC                         ; B84E
    ADC #$00                    ; B84F
    STA $00                     ; B851
    LDA $05BA                   ; B853
    ADC #$0C                    ; B856
    STA $01                     ; B858
    LDY #$00                    ; B85A
    LDA ($00),Y                 ; B85C
    CMP #$01                    ; B85E
    BEQ B1C1_B87D               ; B860
    LDA $05B9                   ; B862
    CLC                         ; B865
    ADC #$01                    ; B866
    STA $05B9                   ; B868
    LDA $05BA                   ; B86B
    ADC #$00                    ; B86E
    STA $05BA                   ; B870
    LDA $05BA                   ; B873
    CMP #$03                    ; B876
    BCS B1C1_B87E               ; B878
    JMP B1C1_B84B               ; B87A
B1C1_B87D:
    RTS                         ; B87D
B1C1_B87E:
    LDA $05B9                   ; B87E
    CMP #$A0                    ; B881
    BCS B1C1_B888               ; B883
    JMP B1C1_B84B               ; B885
B1C1_B888:
    LDA #$01                    ; B888
    STA $05B8                   ; B88A
    INC $05C9                   ; B88D
    LDA $05CF                   ; B890
    CMP #$09                    ; B893
    BEQ B1C1_B89B               ; B895
    INC $05CF                   ; B897
    RTS                         ; B89A
B1C1_B89B:
    INC $05CE                   ; B89B
    LDA #$00                    ; B89E
    STA $05CF                   ; B8A0
    RTS                         ; B8A3
AddEnemy1Direction:
; A to list $05E2 at index $059A
    LDY $059A                   ; B8A4
    STA $05E2,Y                 ; B8A7
    INC $059A                   ; B8AA
    RTS                         ; B8AD
AddEnemy2Direction:
; A to list $05EC at index $05A2
    LDY $05A2                   ; B8AE
    STA $05EC,Y                 ; B8B1
    INC $05A2                   ; B8B4
    RTS                         ; B8B7
AdvanceDrawCell:
; moves ($0589, $058A) one cell in direction $0588 (1 right, 2 left, 4 down, 8 up) then DrawMazeBlock
    LDA $0588                   ; B8B8
    CMP #$01                    ; B8BB
    BNE B1C1_B8C2               ; B8BD
    INC $0589                   ; B8BF
B1C1_B8C2:
    LDA $0588                   ; B8C2
    CMP #$02                    ; B8C5
    BNE B1C1_B8CC               ; B8C7
    DEC $0589                   ; B8C9
B1C1_B8CC:
    LDA $0588                   ; B8CC
    CMP #$04                    ; B8CF
    BNE B1C1_B8D6               ; B8D1
    INC $058A                   ; B8D3
B1C1_B8D6:
    LDA $0588                   ; B8D6
    CMP #$08                    ; B8D9
    BNE B1C1_B8E0               ; B8DB
    DEC $058A                   ; B8DD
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
    STA $05CE                   ; B904
    LDA #$01                    ; B907
    STA $05C9                   ; B909
    STA $05CF                   ; B90C
    LDA #$03                    ; B90F
    STA $05B8                   ; B911
    LDA #$09                    ; B914
    STA $05C8                   ; B916
    LDA #$41                    ; B919
    JSR SetStateMajor           ; B91B
    LDA #$00                    ; B91E
    STA $07CD                   ; B920
    RTS                         ; B923
State41:
    LDA #$00                    ; B924
    STA PadHeld                 ; B926
    LDA $05C9                   ; B928
    CMP #$1F                    ; B92B
    BCC B1C1_B932               ; B92D
    JMP ReturnToMenu            ; B92F
B1C1_B932:
    LDA #$00                    ; B932
    STA $8C                     ; B934
    STA $8D                     ; B936
    STA $8E                     ; B938
    STA $8F                     ; B93A
    LDA #$00                    ; B93C
    STA $55                     ; B93E
    STA $58                     ; B940
    STA $59                     ; B942
    STA PadHeld                 ; B944
    JSR StopObjectMotion        ; B946
    LDA $05B8                   ; B949
    CMP #$03                    ; B94C
    BNE B1C1_B98F               ; B94E
    LDA #$00                    ; B950
    STA $05BC                   ; B952
    STA $05BD                   ; B955
    STA $05BE                   ; B958
    STA $05A5                   ; B95B
    STA $05CD                   ; B95E
    LDA #$01                    ; B961
    STA $05BF                   ; B963
    JSR DrawScore               ; B966
    LDA $05C9                   ; B969
    ASL A                       ; B96C
    ASL A                       ; B96D
    TAY                         ; B96E
    LDA LC3C1,Y                 ; B96F
    STA $058E                   ; B972
    LDA LC3C2,Y                 ; B975
    STA $058D                   ; B978
    LDA LC3C4,Y                 ; B97B
    STA $058C                   ; B97E
    LDA LC3C3,Y                 ; B981
    STA $52                     ; B984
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
    INC $05CB                   ; B9A9
    LDA $05CB                   ; B9AC
    CMP #$40                    ; B9AF
    BCC B1C1_B9B6               ; B9B1
    JMP ReturnToMenu            ; B9B3
B1C1_B9B6:
    RTS                         ; B9B6
B1C1_B9B7:
    LDA #$00                    ; B9B7
    STA $059B                   ; B9B9
    STA $05CC                   ; B9BC
    DEC $05C8                   ; B9BF
    JSR ClearAllObjects         ; B9C2
    LDA #$41                    ; B9C5
    JSR SetStateMajor           ; B9C7
    RTS                         ; B9CA
State42:
    LDA $05C8                   ; B9CB
    BEQ B1C1_B9A3               ; B9CE
    LDA $05B8                   ; B9D0
    BEQ B1C1_BA17               ; B9D3
    JSR ClearAllObjects         ; B9D5
    LDA $05B8                   ; B9D8
    CMP #$02                    ; B9DB
    BEQ B1C1_B9B7               ; B9DD
    CMP #$03                    ; B9DF
    BEQ B1C1_BA03               ; B9E1
    LDA #$00                    ; B9E3
    STA $0588                   ; B9E5
    LDA $05C9                   ; B9E8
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
    LDA $05C9                   ; BA07
    CMP #$1F                    ; BA0A
    BCC B1C1_BA11               ; BA0C
    JMP ReturnToMenu            ; BA0E
B1C1_BA11:
    LDA #$41                    ; BA11
    JSR SetStateMajor           ; BA13
B1C1_BA16:
    RTS                         ; BA16
B1C1_BA17:
    LDA $059B                   ; BA17
    BNE B1C1_BA1F               ; BA1A
    JSR HandlePause             ; BA1C
B1C1_BA1F:
    LDA $05BB                   ; BA1F
    BNE B1C1_BA2B               ; BA22
    JSR RandomNext              ; BA24
    JSR UpdateRoundTimer        ; BA27
    RTS                         ; BA2A
B1C1_BA2B:
    DEC $05BB                   ; BA2B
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
    STA $0587                   ; BA53
    STA $0586                   ; BA56
    STA $0585                   ; BA59
    STA $0589                   ; BA5C
    STA $058A                   ; BA5F
    STA $058B                   ; BA62
    STA $058F                   ; BA65
    STA $059A                   ; BA68
    STA $059B                   ; BA6B
    STA $05AB                   ; BA6E
    STA $05D1                   ; BA71
    STA $05CC                   ; BA74
    STA $05B8                   ; BA77
    STA $05BB                   ; BA7A
    STA $05CA                   ; BA7D
    STA $05CB                   ; BA80
    STA $05C0                   ; BA83
    STA $05D8                   ; BA86
    LDA #$01                    ; BA89
    STA $05D9                   ; BA8B
    LDA #$08                    ; BA8E
    STA $0580                   ; BA90
    STA $0596                   ; BA93
    STA $059C                   ; BA96
    LDA $05CE                   ; BA99
    ASL A                       ; BA9C
    TAY                         ; BA9D
    LDA #$C4                    ; BA9E
    STA $02                     ; BAA0
    LDA #$05                    ; BAA2
    STA $03                     ; BAA4
    JSR QueueDigitTile          ; BAA6
    LDA $05CF                   ; BAA9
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
    STA $0502                   ; BABC
    LDA #$A8                    ; BABF
    STA $0506                   ; BAC1
    LDA #$15                    ; BAC4
    STA $0582                   ; BAC6
    STA $0584                   ; BAC9
    LDA #$00                    ; BACC
    STA $0507                   ; BACE
    LDA #$88                    ; BAD1
    STA $0508                   ; BAD3
    LDA #$11                    ; BAD6
    STA $0581                   ; BAD8
    STA $0583                   ; BADB
    LDA #$00                    ; BADE
    STA $0509                   ; BAE0
    LDA #$0A                    ; BAE3
    STA $0510                   ; BAE5
    LDA #$01                    ; BAE8
    STA $050A                   ; BAEA
    JSR InitSpawnRecord         ; BAED
    JSR SpawnObjectSlot0        ; BAF0
    RTS                         ; BAF3
SpawnEnemy1:
; slot 1 at cell ($0E, $0D) ($0590/$0591)
    LDA #$01                    ; BAF4
    STA $0502                   ; BAF6
    LDA #$68                    ; BAF9
    STA $0506                   ; BAFB
    LDA #$0D                    ; BAFE
    STA $0591                   ; BB00
    LDA #$00                    ; BB03
    STA $0507                   ; BB05
    LDA #$70                    ; BB08
    STA $0508                   ; BB0A
    LDA #$0E                    ; BB0D
    STA $0590                   ; BB0F
    LDA #$00                    ; BB12
    STA $0509                   ; BB14
    LDA #$2A                    ; BB17
    STA $0510                   ; BB19
    LDA #$05                    ; BB1C
    STA $050A                   ; BB1E
    JSR SpawnFromRecord         ; BB21
    RTS                         ; BB24
SpawnEnemy2:
; slot 2 at cell ($14, $0D) ($05A0/$05A1)
    LDA #$02                    ; BB25
    STA $0502                   ; BB27
    LDA #$68                    ; BB2A
    STA $0506                   ; BB2C
    LDA #$0D                    ; BB2F
    STA $05A1                   ; BB31
    LDA #$00                    ; BB34
    STA $0507                   ; BB36
    LDA #$A0                    ; BB39
    STA $0508                   ; BB3B
    LDA #$14                    ; BB3E
    STA $05A0                   ; BB40
    LDA #$00                    ; BB43
    STA $0509                   ; BB45
    LDA #$4A                    ; BB48
    STA $0510                   ; BB4A
    LDA #$05                    ; BB4D
    STA $050A                   ; BB4F
    JSR SpawnFromRecord         ; BB52
    RTS                         ; BB55
SpawnType3Object:
; record type 3 at X $88, Y $40, hit class 3 (SpawnFromRecord)
    LDA #$03                    ; BB56
    STA $0502                   ; BB58
    LDA #$40                    ; BB5B
    STA $0506                   ; BB5D
    LDA #$00                    ; BB60
    STA $0507                   ; BB62
    LDA #$88                    ; BB65
    STA $0508                   ; BB67
    LDA #$00                    ; BB6A
    STA $0509                   ; BB6C
    LDA #$6A                    ; BB6F
    STA $0510                   ; BB71
    LDA #$03                    ; BB74
    STA $050A                   ; BB76
    JSR SpawnFromRecord         ; BB79
    RTS                         ; BB7C
SpawnType4Object:
; record type 4 at X $68, Y $B8, hit class 4
    LDA #$04                    ; BB7D
    STA $0502                   ; BB7F
    LDA #$B8                    ; BB82
    STA $0506                   ; BB84
    LDA #$00                    ; BB87
    STA $0507                   ; BB89
    LDA #$68                    ; BB8C
    STA $0508                   ; BB8E
    LDA #$00                    ; BB91
    STA $0509                   ; BB93
    LDA #$6A                    ; BB96
    STA $0510                   ; BB98
    LDA #$04                    ; BB9B
    STA $050A                   ; BB9D
    JSR SpawnFromRecord         ; BBA0
    RTS                         ; BBA3
SpawnType5Object:
; record type 5 at 0,0
    LDA #$05                    ; BBA4
    STA $0502                   ; BBA6
    LDA #$00                    ; BBA9
    STA $0507                   ; BBAB
    STA $0506                   ; BBAE
    STA $0508                   ; BBB1
    STA $0509                   ; BBB4
    LDA #$6A                    ; BBB7
    STA $0510                   ; BBB9
    JSR SpawnFromRecord         ; BBBC
    RTS                         ; BBBF
SpawnType7Object:
; record type 7 at X $80, Y $70
    LDA #$07                    ; BBC0
    STA $0502                   ; BBC2
    LDA #$70                    ; BBC5
    STA $0506                   ; BBC7
    LDA #$80                    ; BBCA
    STA $0508                   ; BBCC
    LDA #$00                    ; BBCF
    STA $0507                   ; BBD1
    STA $0509                   ; BBD4
    LDA #$6A                    ; BBD7
    STA $0510                   ; BBD9
    LDA #$00                    ; BBDC
    STA $050A                   ; BBDE
    JSR SpawnFromRecord         ; BBE1
    RTS                         ; BBE4
SpawnType8Object:
; record type 8 at X $88, Y $70
    LDA #$08                    ; BBE5
    STA $0502                   ; BBE7
    LDA #$70                    ; BBEA
    STA $0506                   ; BBEC
    LDA #$88                    ; BBEF
    STA $0508                   ; BBF1
    LDA #$00                    ; BBF4
    STA $0507                   ; BBF6
    STA $0509                   ; BBF9
    LDA #$6A                    ; BBFC
    STA $0510                   ; BBFE
    LDA #$00                    ; BC01
    STA $050A                   ; BC03
    JSR SpawnFromRecord         ; BC06
    RTS                         ; BC09
SpawnType9Object:
; record type 9 at X $90, Y $70
    LDA #$09                    ; BC0A
    STA $0502                   ; BC0C
    LDA #$70                    ; BC0F
    STA $0506                   ; BC11
    LDA #$90                    ; BC14
    STA $0508                   ; BC16
    LDA #$00                    ; BC19
    STA $0507                   ; BC1B
    STA $0509                   ; BC1E
    LDA #$6A                    ; BC21
    STA $0510                   ; BC23
    LDA #$00                    ; BC26
    STA $050A                   ; BC28
    JSR SpawnFromRecord         ; BC2B
    RTS                         ; BC2E
SpawnType10Object:
; record type $0A at X $98, Y $70
    LDA #$0A                    ; BC2F
    STA $0502                   ; BC31
    LDA #$70                    ; BC34
    STA $0506                   ; BC36
    LDA #$98                    ; BC39
    STA $0508                   ; BC3B
    LDA #$00                    ; BC3E
    STA $0507                   ; BC40
    STA $0509                   ; BC43
    LDA #$6A                    ; BC46
    STA $0510                   ; BC48
    LDA #$00                    ; BC4B
    STA $050A                   ; BC4D
    JSR SpawnFromRecord         ; BC50
    RTS                         ; BC53
SpawnType11Object:
; record type $0B at X $CB, Y $C0
    LDA #$0B                    ; BC54
    STA $0502                   ; BC56
    LDA #$C0                    ; BC59
    STA $0506                   ; BC5B
    LDA #$CB                    ; BC5E
    STA $0508                   ; BC60
    LDA #$00                    ; BC63
    STA $0507                   ; BC65
    STA $0509                   ; BC68
    LDA #$6A                    ; BC6B
    STA $0510                   ; BC6D
    JSR SpawnFromRecord         ; BC70
    RTS                         ; BC73
InitSpawnRecord:
; clears the spawn record fields $0503-$0511 ($050C = $FF, $050E = 2) and points $04/$05 at $0502
    LDA #$00                    ; BC74
    STA $0503                   ; BC76
    LDA #$00                    ; BC79
    STA $0504                   ; BC7B
    LDA #$00                    ; BC7E
    STA $0505                   ; BC80
    LDA #$00                    ; BC83
    STA $050B                   ; BC85
    LDA #$FF                    ; BC88
    STA $050C                   ; BC8A
    LDA #$00                    ; BC8D
    STA $050D                   ; BC8F
    LDA #$02                    ; BC92
    STA $050E                   ; BC94
    LDA #$00                    ; BC97
    STA $050F                   ; BC99
    LDA #$00                    ; BC9C
    STA $0511                   ; BC9E
    LDA #$02                    ; BCA1
    STA $04                     ; BCA3
    LDA #$05                    ; BCA5
    STA $05                     ; BCA7
    RTS                         ; BCA9
B1C1_BCAA:
    LDA $05B8                   ; BCAA
    BNE B1C1_BCB2               ; BCAD
    DEC $05C8                   ; BCAF
B1C1_BCB2:
    LDA #$03                    ; BCB2
    STA $05B8                   ; BCB4
    RTS                         ; BCB7
UpdateRoundTimer:
; frame count $058B: every 96 frames (every 4 when $05B8 = 1) $058C - 1 and DrawRoundTimer
    LDA $058E                   ; BCB8
    BNE B1C1_BCC7               ; BCBB
    LDA $058D                   ; BCBD
    BNE B1C1_BCC7               ; BCC0
    LDA $058C                   ; BCC2
    BEQ B1C1_BCAA               ; BCC5
B1C1_BCC7:
    INC $058B                   ; BCC7
    LDA $05B8                   ; BCCA
    CMP #$01                    ; BCCD
    BEQ B1C1_BCDB               ; BCCF
    LDA $058B                   ; BCD1
    CMP #$60                    ; BCD4
    BCC B1C1_BD03               ; BCD6
    JMP B1C1_BCE2               ; BCD8
B1C1_BCDB:
    LDA $058B                   ; BCDB
    CMP #$04                    ; BCDE
    BCC B1C1_BD03               ; BCE0
B1C1_BCE2:
    INC $058F                   ; BCE2
    INC $05A5                   ; BCE5
    LDA #$00                    ; BCE8
    STA $058B                   ; BCEA
    LDA $058C                   ; BCED
    BEQ B1C1_BD04               ; BCF0
    DEC $058C                   ; BCF2
    JSR DrawRoundTimer          ; BCF5
    LDA $05B8                   ; BCF8
    CMP #$01                    ; BCFB
    BNE B1C1_BD03               ; BCFD
    JSR AddHundredToScore       ; BCFF
    RTS                         ; BD02
B1C1_BD03:
    RTS                         ; BD03
B1C1_BD04:
    LDA $058D                   ; BD04
    BEQ B1C1_BD1F               ; BD07
    DEC $058D                   ; BD09
    LDA #$09                    ; BD0C
    STA $058C                   ; BD0E
    JSR DrawRoundTimer          ; BD11
    LDA $05B8                   ; BD14
    CMP #$01                    ; BD17
    BNE B1C1_BD03               ; BD19
    JSR AddHundredToScore       ; BD1B
    RTS                         ; BD1E
B1C1_BD1F:
    LDA $058E                   ; BD1F
    BEQ B1C1_BD03               ; BD22
    DEC $058E                   ; BD24
    LDA #$09                    ; BD27
    STA $058D                   ; BD29
    STA $058C                   ; BD2C
    JSR DrawRoundTimer          ; BD2F
    LDA $05B8                   ; BD32
    CMP #$01                    ; BD35
    BNE B1C1_BD03               ; BD37
    JSR AddHundredToScore       ; BD39
    RTS                         ; BD3C
DrawRoundTimer:
; digits $058E/$058D/$058C at PPU $0344, $0384, $03C4
    LDA $058E                   ; BD3D
    ASL A                       ; BD40
    TAY                         ; BD41
    LDA #$44                    ; BD42
    STA $02                     ; BD44
    LDA #$03                    ; BD46
    STA $03                     ; BD48
    JSR QueueDigitTile          ; BD4A
    LDA $058D                   ; BD4D
    ASL A                       ; BD50
    TAY                         ; BD51
    LDA #$84                    ; BD52
    STA $02                     ; BD54
    LDA #$03                    ; BD56
    STA $03                     ; BD58
    JSR QueueDigitTile          ; BD5A
    LDA $058C                   ; BD5D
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
    STA $0502                   ; BD91
    LDA #$00                    ; BD94
    STA $0503                   ; BD96
    LDA #$00                    ; BD99
    STA $0504                   ; BD9B
    LDA #$00                    ; BD9E
    STA $0505                   ; BDA0
    LDA EVTYPosiL,Y             ; BDA3
    STA $0506                   ; BDA6
    LDA $0850,Y                 ; BDA9
    STA $0507                   ; BDAC
    LDA EVTXPosiL,Y             ; BDAF
    STA $0508                   ; BDB2
    LDA $0880,Y                 ; BDB5
    STA $0509                   ; BDB8
    LDA #$00                    ; BDBB
    STA $050A                   ; BDBD
    LDA #$00                    ; BDC0
    STA $050B                   ; BDC2
    LDA #$FF                    ; BDC5
    STA $050C                   ; BDC7
    LDA #$00                    ; BDCA
    STA $050D                   ; BDCC
    LDA #$02                    ; BDCF
    STA $050E                   ; BDD1
    LDA #$00                    ; BDD4
    STA $050F                   ; BDD6
    LDA #$6A                    ; BDD9
    STA $0510                   ; BDDB
    LDA #$00                    ; BDDE
    STA $0511                   ; BDE0
    LDA #$02                    ; BDE3
    STA $04                     ; BDE5
    LDA #$05                    ; BDE7
    STA $05                     ; BDE9
    JSR EmptyRoutine            ; BDEB
    JSR SpawnObjectSlots1to11   ; BDEE
    RTS                         ; BDF1
AddHundredToScore:
; score digit $05C5 + 1 with carry into $05C4-$05C1; all seven digits 9 when it overflows; called per timer step while $05B8 = 1
    LDA $05C5                   ; BDF2
    CMP #$09                    ; BDF5
    BEQ B1C1_BDFD               ; BDF7
    INC $05C5                   ; BDF9
    RTS                         ; BDFC
B1C1_BDFD:
    LDA $05C4                   ; BDFD
    CMP #$09                    ; BE00
    BEQ B1C1_BE0D               ; BE02
    INC $05C4                   ; BE04
    LDA #$00                    ; BE07
    STA $05C5                   ; BE09
    RTS                         ; BE0C
B1C1_BE0D:
    LDA $05C3                   ; BE0D
    CMP #$09                    ; BE10
    BEQ B1C1_BE1D               ; BE12
    INC $05C3                   ; BE14
    LDA #$00                    ; BE17
    STA $05C4                   ; BE19
    RTS                         ; BE1C
B1C1_BE1D:
    LDA $05C2                   ; BE1D
    CMP #$09                    ; BE20
    BEQ B1C1_BE2D               ; BE22
    INC $05C2                   ; BE24
    LDA #$00                    ; BE27
    STA $05C3                   ; BE29
    RTS                         ; BE2C
B1C1_BE2D:
    LDA $05C1                   ; BE2D
    CMP #$09                    ; BE30
    BEQ B1C1_BE3D               ; BE32
    INC $05C1                   ; BE34
    LDA #$00                    ; BE37
    STA $05C2                   ; BE39
    RTS                         ; BE3C
B1C1_BE3D:
    LDA #$09                    ; BE3D
    JSR FillScoreDigits         ; BE3F
    RTS                         ; BE42
B1C1_BE43:
    RTS                         ; BE43
ShowRoundClearMessage:
; once ($05D1): 4 x 2 block from screen offset $095C at PPU $03DE, QueueTwoMazeBlocks, then waits for the NMI
    LDA $05D1                   ; BE44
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
    STA $05D1                   ; BE69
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
    .byte $09,$00,$08,$01,$07,$02,$06,$03,$05,$04,$04,$05,$03,$06,$02,$07
    .byte $01,$08,$00,$09
FillScoreDigits:
; A to all seven score digits $05C1-$05C7
    STA $05C1                   ; BEA6
    STA $05C2                   ; BEA9
    STA $05C3                   ; BEAC
    STA $05C4                   ; BEAF
    STA $05C5                   ; BEB2
    STA $05C6                   ; BEB5
    STA $05C7                   ; BEB8
    RTS                         ; BEBB
SetScoreCarryBit1:
; AddBonusToScore: when score digit $05C6 is $0A or more, $05C0 += 2
    .byte $AD
; data region $383EBD-$383EEE (code): bank 1C1 $BEBD-$BEEE: three score-carry routines at $BEBC, $BECD and $BEDE (LDA digit / CMP #$0A / BCC to the RTS at $BECC / ADC a carry bit into $05C0); called by JSR $BEBC ($C501, $C538), JSR $BECD ($C50E, $C556) and JSR $BEDE ($C51B, $C575) in AddBonusToScore (bank 1C6), which AwardCatchBonus calls from $B832 in this bank, so bank 1C1 is at $A000 when they run
    .byte $C6,$05,$C9,$0A,$90,$09,$A9,$02,$18,$6D,$C0,$05,$8D,$C0,$05,$60
SetScoreCarryBit2:
; when score digit $05C5 is $0A or more, $05C0 += 4
    .byte $AD,$C5,$05,$C9,$0A,$90,$F8,$A9,$04,$18,$6D,$C0,$05,$8D,$C0,$05
    .byte $60
SetScoreCarryBit3:
; when score digit $05C4 is $0A or more, $05C0 += 8
    .byte $AD,$C4,$05,$C9,$0A,$90,$E7,$A9,$08,$18,$6D,$C0,$05,$8D,$C0,$05
    .byte $60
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
    LDA $05D1                   ; BF2E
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
    STA $05D1                   ; BF50
    LDA NMIFlag                 ; BF53
    AND #$7F                    ; BF55
    STA NMIFlag                 ; BF57
    JSR WaitNMI                 ; BF59
    RTS                         ; BF5C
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
