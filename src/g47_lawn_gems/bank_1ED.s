; Lawn Gems -- bank $1ED, file $3DA000-$3DBFFF, CPU $A000-$BFFF
; code 7269 bytes, CPU data 579, graphics 0, untouched 511
.segment "BANK_1ED"

; data region $3DA000-$3DA000 (unused): bank 1ED $A000: bank ID byte, the bank's offset in the module in 4 KB units ($0A; bank 1EE holds $0C and 1EF $0E, as Fun Moves' $0FC-$0FF hold $18-$1E); nothing reads it; the object type table follows at $A001
    .byte $0A
B1ED_A001:
    .addr B1ED_A021             ; A001
    .addr B1ED_A5F6             ; A003
    .addr B1ED_A7F2             ; A005
    .addr B1ED_A8E1             ; A007
    .addr LD01B                 ; A009
    .addr LD173                 ; A00B
    .addr LD0E6                 ; A00D
    .addr LCC3F                 ; A00F
    .addr LCC0C                 ; A011
    .addr LCBA6                 ; A013
    .addr LCAC4                 ; A015
    .addr LCB23                 ; A017
    .addr LD50A                 ; A019
    .addr LD85A                 ; A01B
    .addr LD964                 ; A01D
; data region $3DA01F-$3DA020 (table): bank 1ED: entry 15 of the object type table at $A001 (16 words up to $A021), read by EVTCVTFun with the object type (EVTType) * 2
    .addr LDB92                 ; A01F
B1ED_A021:
    .addr B1ED_A023             ; A021
B1ED_A023:
    .addr B1ED_A025             ; A023
B1ED_A025:
    .addr B1ED_A029             ; A025
    .addr B1ED_A08F             ; A027
B1ED_A029:
    .addr B1ED_A041             ; A029
    .byte $20,$04,$00,$00,$00,$00
B1ED_A031:
    .byte $1B,$1C,$1D,$1C
B1ED_A035:
    .byte $1E,$1F,$20,$1F
B1ED_A039:
    .byte $21,$22,$23,$22
B1ED_A03D:
    .byte $18,$19,$1A,$19
B1ED_A041:
    JSR StopObjectY             ; A041
    JSR StopObjectX             ; A044
    JSR CheckPlayerBButton      ; A047
    LDA LevelEndState           ; A04A
    CMP #$02                    ; A04D
    BEQ B1ED_A07A               ; A04F
    JSR CheckPlayerHitByClass4  ; A051
    JSR CheckPlayerHitByClass6  ; A054
    JSR CheckPlayerHitByClass5  ; A057
    JSR SpawnExitWhenGemsDone   ; A05A
    JSR CheckPlayerHitByClass2or8; A05D
    JSR CheckPlayerHitByClass7  ; A060
    LDA PlayerStepDir           ; A063
    CMP #$01                    ; A066
    BEQ B1ED_A07E               ; A068
    CMP #$02                    ; A06A
    BEQ B1ED_A082               ; A06C
    CMP #$03                    ; A06E
    BEQ B1ED_A086               ; A070
    CMP #$04                    ; A072
    BEQ B1ED_A08A               ; A074
    JSR HandlePlayerPad         ; A076
    RTS                         ; A079
B1ED_A07A:
    JSR DecrementCounter05D1    ; A07A
    RTS                         ; A07D
B1ED_A07E:
    JSR StepPlayerLeft          ; A07E
    RTS                         ; A081
B1ED_A082:
    JSR StepPlayerRight         ; A082
    RTS                         ; A085
B1ED_A086:
    JSR StepPlayerUp            ; A086
    RTS                         ; A089
B1ED_A08A:
    JSR StepPlayerDown          ; A08A
    RTS                         ; A08D
; data region $3DA08E-$3DA08E (unused): bank 1ED $A08E: a second RTS ($60) directly after the RTS at $A08D that ends the routine before it, followed by the action record $A08F; control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 1E8-1EF gives $A08E and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $A08D
    .byte $60
B1ED_A08F:
    .addr B1ED_A0A7             ; A08F
    .byte $10,$04,$00,$00,$00,$00
B1ED_A097:
    .byte $41,$1C,$41,$1C
B1ED_A09B:
    .byte $43,$44,$45,$46
B1ED_A09F:
    JSR CheckPlayerHitByClass2or8; A09F
    RTS                         ; A0A2
B1ED_A0A3:
    JSR FinishPlayerGameOver    ; A0A3
    RTS                         ; A0A6
B1ED_A0A7:
    LDA PlayerHitCount          ; A0A7
    CMP #$02                    ; A0AA
    BEQ B1ED_A0A3               ; A0AC
    LDA #$01                    ; A0AE
    STA PlayerStepEnded         ; A0B0
    LDA #<B1ED_A097             ; A0B3
    STA ObjAnimListLo,X         ; A0B5
    LDA #>B1ED_A097             ; A0B8
    STA ObjAnimListHi,X         ; A0BA
    JSR CheckAnimLastTick       ; A0BD
    BNE B1ED_A09F               ; A0C0
    JSR ClearObject             ; A0C2
    JSR DrawMowedCellAtPlayer   ; A0C5
    LDA PlayerXSaved            ; A0C8
    STA SpawnX                  ; A0CB
    LDA PlayerYSaved            ; A0CE
    CLC                         ; A0D1
    ADC #$10                    ; A0D2
    STA SpawnY                  ; A0D4
    LDA StepFrameCount          ; A0D7
    CMP #$00                    ; A0DA
    BNE B1ED_A0F4               ; A0DC
    LDA StepBlocked             ; A0DE
    CMP #$01                    ; A0E1
    BEQ B1ED_A0FC               ; A0E3
    LDA PlayerXSaved            ; A0E5
    STA SpawnX                  ; A0E8
    LDA PlayerYSaved            ; A0EB
    CLC                         ; A0EE
    ADC #$10                    ; A0EF
    STA SpawnY                  ; A0F1
B1ED_A0F4:
    LDA #$02                    ; A0F4
    LDY TargetCell              ; A0F6
    STA CellTypes,Y             ; A0F9
B1ED_A0FC:
    LDA #$00                    ; A0FC
    STA SpawnXHi                ; A0FE
B1ED_A101:
    STA SpawnYHi                ; A101
    LDA #$00                    ; A104
    STA SpawnType               ; A106
    JSR SpawnPlayer             ; A109
    LDA #$06                    ; A10C
    STA $03                     ; A10E
    LDA #$26                    ; A110
    STA $02                     ; A112
    LDA #$08                    ; A114
    STA $05                     ; A116
    LDA #$14                    ; A118
    STA $04                     ; A11A
    LDA #$04                    ; A11C
    STA $06                     ; A11E
    LDA #$01                    ; A120
    STA $07                     ; A122
    JSR QueueScreenBlockX2      ; A124
    LDA #$00                    ; A127
    STA PlayerHitFlag           ; A129
    STA PlayerStepDir           ; A12C
    STA StepFrameCount          ; A12F
    LDA #$00                    ; A132
    STA BlockAboveFound         ; A134
    RTS                         ; A137
FinishPlayerGameOver:
; player handler pointer $A09B; on the last animation tick (CheckAnimLastTick) queues the 4 x 1 block $0854 at PPU $0626, DrawStatusIcon06AC, ClearAllObjects, $05DC = 2, SpawnType9
    LDA #<B1ED_A09B             ; A138
    STA ObjAnimListLo,X         ; A13A
    LDA #>B1ED_A09B             ; A13D
    STA ObjAnimListHi,X         ; A13F
    JSR CheckAnimLastTick       ; A142
    BNE B1ED_A171               ; A145
    LDA #$06                    ; A147
    STA $03                     ; A149
    LDA #$26                    ; A14B
    STA $02                     ; A14D
    LDA #$08                    ; A14F
    STA $05                     ; A151
    LDA #$54                    ; A153
    STA $04                     ; A155
    LDA #$04                    ; A157
    STA $06                     ; A159
    LDA #$01                    ; A15B
    STA $07                     ; A15D
    JSR QueueScreenBlockX2      ; A15F
    JSR DrawStatusIcon06AC      ; A162
    JSR ClearAllObjects         ; A165
    LDA #$02                    ; A168
    STA LevelEndState           ; A16A
    JSR SpawnType9              ; A16D
    RTS                         ; A170
B1ED_A171:
    RTS                         ; A171
HandlePlayerPad:
; JumpTableA on PadHeld & $0F: HeldRight/Left/Down/Up start a step
    LDA PadHeld                 ; A172
    AND #$0F                    ; A174
    JSR JumpTableA              ; A176
    .word HeldOther             ; A179
    .word HeldRight             ; A17B
    .word HeldLeft              ; A17D
    .word HeldOther             ; A17F
    .word HeldDown              ; A181
    .word HeldOther             ; A183
    .word HeldOther             ; A185
    .word HeldOther             ; A187
    .word HeldUp                ; A189
    .word HeldOther             ; A18B
    .word HeldOther             ; A18D
; data region $3DA18F-$3DA198 (table): bank 1ED: entries 11-15 (all HeldOther) of HandlePlayerPad's JumpTableA table at $A179 (16 words up to HeldOther $A199), read with PadHeld & $0F
    .word HeldOther             ; A18F
    .word HeldOther             ; A191
    .word HeldOther             ; A193
    .word HeldOther             ; A195
    .word HeldOther             ; A197
HeldOther:
    RTS                         ; A199
HeldLeft:
    LDA EVTXPosiL,X             ; A19A
    CMP #$18                    ; A19D
    BEQ HeldOther               ; A19F
    LDA #$00                    ; A1A1
    STA PlayerFacing            ; A1A3
    LDA #$01                    ; A1A6
    STA PushDir                 ; A1A8
    JSR FindPlayerTargetCell    ; A1AB
    LDA StepBlocked             ; A1AE
    CMP #$01                    ; A1B1
    BEQ HeldOther               ; A1B3
StepPlayerLeft:
; $057A = 1, $0582 + 1; after 16 frames DrawMowedCellAtPlayer (unless $0586) and the step ends; else handler $A035 and X speed -1
    LDA #$01                    ; A1B5
    STA PlayerStepDir           ; A1B7
    INC StepFrameCount          ; A1BA
    LDA StepFrameCount          ; A1BD
    CMP #$11                    ; A1C0
    BCC B1ED_A1D7               ; A1C2
    LDA NoMowDraw               ; A1C4
    CMP #$00                    ; A1C7
    BNE B1ED_A1CE               ; A1C9
    JSR DrawMowedCellAtPlayer   ; A1CB
B1ED_A1CE:
    LDA #$00                    ; A1CE
    STA StepFrameCount          ; A1D0
    STA PlayerStepDir           ; A1D3
    RTS                         ; A1D6
B1ED_A1D7:
    LDA #<B1ED_A035             ; A1D7
    STA ObjAnimListLo,X         ; A1D9
    LDA #>B1ED_A035             ; A1DC
    STA ObjAnimListHi,X         ; A1DE
    LDA #$00                    ; A1E1
    STA ObjSpeedXFrac,X         ; A1E3
    LDA #$FF                    ; A1E6
    STA ObjSpeedXLo,X           ; A1E8
    LDA #$FF                    ; A1EB
    STA ObjSpeedXHi,X           ; A1ED
    RTS                         ; A1F0
HeldRight:
    LDA EVTXPosiL,X             ; A1F1
    CMP #$E8                    ; A1F4
    BCS B1ED_A248               ; A1F6
    LDA #$01                    ; A1F8
    STA PlayerFacing            ; A1FA
    LDA #$02                    ; A1FD
    STA PushDir                 ; A1FF
    JSR FindPlayerTargetCell    ; A202
    LDA StepBlocked             ; A205
    CMP #$01                    ; A208
    BEQ HeldOther               ; A20A
StepPlayerRight:
; $057A = 2: as StepPlayerLeft with handler $A039 and X speed +1
    LDA #$02                    ; A20C
    STA PlayerStepDir           ; A20E
    INC StepFrameCount          ; A211
    LDA StepFrameCount          ; A214
    CMP #$11                    ; A217
    BCC B1ED_A22E               ; A219
    LDA NoMowDraw               ; A21B
    CMP #$00                    ; A21E
    BNE B1ED_A225               ; A220
    JSR DrawMowedCellAtPlayer   ; A222
B1ED_A225:
    LDA #$00                    ; A225
    STA StepFrameCount          ; A227
    STA PlayerStepDir           ; A22A
    RTS                         ; A22D
B1ED_A22E:
    LDA #<B1ED_A039             ; A22E
    STA ObjAnimListLo,X         ; A230
    LDA #>B1ED_A039             ; A233
    STA ObjAnimListHi,X         ; A235
    LDA #$00                    ; A238
    STA ObjSpeedXFrac,X         ; A23A
    LDA #$01                    ; A23D
    STA ObjSpeedXLo,X           ; A23F
    LDA #$00                    ; A242
    STA ObjSpeedXHi,X           ; A244
    RTS                         ; A247
B1ED_A248:
    RTS                         ; A248
HeldUp:
    LDA EVTYPosiL,X             ; A249
    CMP #$28                    ; A24C
    BEQ B1ED_A248               ; A24E
    LDA #$02                    ; A250
    STA PlayerFacing            ; A252
    LDA #$00                    ; A255
    STA PushDir                 ; A257
    JSR FindPlayerTargetCell    ; A25A
    LDA StepBlocked             ; A25D
    CMP #$01                    ; A260
    BEQ B1ED_A248               ; A262
StepPlayerUp:
; $057A = 3: as StepPlayerLeft with handler $A03D and Y speed -1
    LDA #$03                    ; A264
    STA PlayerStepDir           ; A266
    INC StepFrameCount          ; A269
    LDA StepFrameCount          ; A26C
    CMP #$11                    ; A26F
    BCC B1ED_A286               ; A271
    LDA NoMowDraw               ; A273
    CMP #$00                    ; A276
    BNE B1ED_A27D               ; A278
    JSR DrawMowedCellAtPlayer   ; A27A
B1ED_A27D:
    LDA #$00                    ; A27D
    STA StepFrameCount          ; A27F
    STA PlayerStepDir           ; A282
    RTS                         ; A285
B1ED_A286:
    LDA #<B1ED_A03D             ; A286
    STA ObjAnimListLo,X         ; A288
    LDA #>B1ED_A03D             ; A28B
    STA ObjAnimListHi,X         ; A28D
    LDA #$00                    ; A290
    STA ObjSpeedYFrac,X         ; A292
    LDA #$FF                    ; A295
    STA ObjSpeedYLo,X           ; A297
    LDA #$FF                    ; A29A
    STA ObjSpeedYHi,X           ; A29C
    RTS                         ; A29F
B1ED_A2A0:
    RTS                         ; A2A0
HeldDown:
    LDA EVTYPosiL,X             ; A2A1
    CMP #$B8                    ; A2A4
    BCS B1ED_A2A0               ; A2A6
    LDA #$03                    ; A2A8
    STA PlayerFacing            ; A2AA
    LDA #$00                    ; A2AD
    STA PushDir                 ; A2AF
    JSR FindPlayerTargetCell    ; A2B2
    LDA StepBlocked             ; A2B5
    CMP #$01                    ; A2B8
    BEQ B1ED_A2A0               ; A2BA
StepPlayerDown:
; $057A = 4: as StepPlayerLeft with handler $A031 and Y speed +1
    LDA #$04                    ; A2BC
    STA PlayerStepDir           ; A2BE
    INC StepFrameCount          ; A2C1
    LDA StepFrameCount          ; A2C4
    CMP #$11                    ; A2C7
    BCC B1ED_A2DE               ; A2C9
    LDA NoMowDraw               ; A2CB
    CMP #$00                    ; A2CE
    BNE B1ED_A2D5               ; A2D0
    JSR DrawMowedCellAtPlayer   ; A2D2
B1ED_A2D5:
    LDA #$00                    ; A2D5
    STA StepFrameCount          ; A2D7
    STA PlayerStepDir           ; A2DA
    RTS                         ; A2DD
B1ED_A2DE:
    LDA #<B1ED_A031             ; A2DE
    STA ObjAnimListLo,X         ; A2E0
    LDA #>B1ED_A031             ; A2E3
    STA ObjAnimListHi,X         ; A2E5
    LDA #$00                    ; A2E8
    STA ObjSpeedYFrac,X         ; A2EA
    LDA #$01                    ; A2ED
    STA ObjSpeedYLo,X           ; A2EF
    LDA #$00                    ; A2F2
    STA ObjSpeedYHi,X           ; A2F4
    RTS                         ; A2F7
B1ED_A2F8:
    RTS                         ; A2F8
FindPlayerTargetCell:
; target X/Y from the player position and the direction table $A4AC ($0585), then searches the cell coordinate tables ($058B)
    LDA StepFrameCount          ; A2F9
    CMP #$00                    ; A2FC
    BNE B1ED_A2F8               ; A2FE
    LDA #$FF                    ; A300
    STA TargetCell              ; A302
    LDA PlayerFacing            ; A305
    ASL A                       ; A308
    TAY                         ; A309
    LDA B1ED_A4AD,Y             ; A30A
    STA TargetX                 ; A30D
    LDA B1ED_A4AC,Y             ; A310
    STA TargetY                 ; A313
    LDA EVTXPosiL,X             ; A316
    STA PlayerXSaved            ; A319
    SEC                         ; A31C
    SBC TargetX                 ; A31D
    STA TargetX                 ; A320
    LDA EVTYPosiL,X             ; A323
    STA PlayerYSaved            ; A326
    SEC                         ; A329
    SBC TargetY                 ; A32A
    STA TargetY                 ; A32D
B1ED_A330:
    INC TargetCell              ; A330
    LDA TargetCell              ; A333
    CMP #$7E                    ; A336
    BCS B1ED_A353               ; A338
    LDA TargetCell              ; A33A
    ASL A                       ; A33D
    TAY                         ; A33E
    LDA B1ED_B2B0,Y             ; A33F
    CMP TargetX                 ; A342
    BNE B1ED_A330               ; A345
    LDA B1ED_B2AF,Y             ; A347
    CMP TargetY                 ; A34A
    BNE B1ED_A330               ; A34D
    JSR CheckPlayerTargetCell   ; A34F
    RTS                         ; A352
B1ED_A353:
    LDA TargetCell              ; A353
    SEC                         ; A356
    SBC #$7E                    ; A357
    STA CellScanIndex           ; A359
    LDA CellScanIndex           ; A35C
    ASL A                       ; A35F
    TAY                         ; A360
    LDA B1ED_B3AC,Y             ; A361
    CMP TargetX                 ; A364
    BNE B1ED_A330               ; A367
    LDA B1ED_B3AB,Y             ; A369
    CMP TargetY                 ; A36C
    BNE B1ED_A330               ; A36F
    JSR CheckPlayerTargetCell   ; A371
    RTS                         ; A374
B1ED_A375:
    LDA #$01                    ; A375
    STA EVTAction,X             ; A377
    LDA EVTConvert,X            ; A37A
    AND #$8F                    ; A37D
    ORA #$80                    ; A37F
    STA EVTConvert,X            ; A381
    RTS                         ; A384
CheckPlayerTargetCell:
; unless $05C8 = 2, branches on the type of the target cell $058B: 1 and 3; 4; 0 and 5-8
    LDA PlayerHitCount          ; A385
    CMP #$02                    ; A388
    BEQ B1ED_A375               ; A38A
    LDY TargetCell              ; A38C
    LDA CellTypes,Y             ; A38F
    CMP #$01                    ; A392
    BEQ B1ED_A3CC               ; A394
    CMP #$03                    ; A396
    BEQ B1ED_A3CC               ; A398
    CMP #$00                    ; A39A
    BEQ ScoreAndMowTarget       ; A39C
    CMP #$04                    ; A39E
    BEQ B1ED_A3E4               ; A3A0
    CMP #$05                    ; A3A2
    BEQ ScoreAndMowTarget       ; A3A4
    CMP #$06                    ; A3A6
    BEQ ScoreAndMowTarget       ; A3A8
    CMP #$07                    ; A3AA
    BEQ ScoreAndMowTarget       ; A3AC
    CMP #$08                    ; A3AE
    BEQ ScoreAndMowTarget       ; A3B0
    LDA BlockAboveFound         ; A3B2
    CMP #$00                    ; A3B5
    BEQ AllowStepNoMowDraw      ; A3B7
    LDA #$00                    ; A3B9
    STA BlockAboveFound         ; A3BB
    LDA ReleaseAsType13         ; A3BE
    CMP #$01                    ; A3C1
    BEQ B1ED_A3D2               ; A3C3
    JSR ReleaseType4AsType1Object; A3C5
    JSR AllowStepNoMowDraw      ; A3C8
    RTS                         ; A3CB
B1ED_A3CC:
    LDA #$01                    ; A3CC
    STA StepBlocked             ; A3CE
    RTS                         ; A3D1
B1ED_A3D2:
    JSR ReleaseType4AsType13Object; A3D2
    JSR AllowStepNoMowDraw      ; A3D5
    RTS                         ; A3D8
AllowStepNoMowDraw:
; $0580 = 0 (the step may go on), $0586 = 1 (no mowed block drawn when it ends)
    LDA #$01                    ; A3D9
    STA NoMowDraw               ; A3DB
    LDA #$00                    ; A3DE
    STA StepBlocked             ; A3E0
    RTS                         ; A3E3
B1ED_A3E4:
    LDA PushDir                 ; A3E4
    CMP #$00                    ; A3E7
    BEQ B1ED_A440               ; A3E9
    JSR CheckPushDestination    ; A3EB
    LDA FindResult              ; A3EE
    CMP #$00                    ; A3F1
    BEQ B1ED_A440               ; A3F3
    JSR ScoreAndMowTarget       ; A3F5
    LDA #$01                    ; A3F8
    STA PushDir                 ; A3FA
    LDY TargetCell              ; A3FD
    LDA #$02                    ; A400
    STA CellTypes,Y             ; A402
    JSR SpawnType2AheadOfObject ; A405
    JSR FindType4AtPosition     ; A408
    JSR DrawMowedCellAtPlayer   ; A40B
    RTS                         ; A40E
ScoreAndMowTarget:
; ScoreTargetCell; for a cell type other than 0 and 4 also DecrementGemsLeft and IncrementGemsTaken; then MowTargetCell (with ReleaseType4AsType1Object or ReleaseType4AsType13Object first when $058F is set)
    JSR ScoreTargetCell         ; A40F
    LDY TargetCell              ; A412
    LDA CellTypes,Y             ; A415
    CMP #$00                    ; A418
    BEQ B1ED_A426               ; A41A
    CMP #$04                    ; A41C
    BEQ B1ED_A426               ; A41E
    JSR DecrementGemsLeft       ; A420
    JSR IncrementGemsTaken      ; A423
B1ED_A426:
    LDA BlockAboveFound         ; A426
    CMP #$00                    ; A429
    BEQ MowTargetCell           ; A42B
    LDA #$00                    ; A42D
    STA BlockAboveFound         ; A42F
    LDA ReleaseAsType13         ; A432
    CMP #$01                    ; A435
    BEQ B1ED_A449               ; A437
    JSR ReleaseType4AsType1Object; A439
    JSR MowTargetCell           ; A43C
    RTS                         ; A43F
B1ED_A440:
    LDA #$01                    ; A440
    STA NoMowDraw               ; A442
    STA StepBlocked             ; A445
    RTS                         ; A448
B1ED_A449:
    JSR ReleaseType4AsType13Object; A449
    JSR MowTargetCell           ; A44C
    RTS                         ; A44F
MowTargetCell:
; FindType4AbovePlayer; then $0580 = $0586 = 0 and the target cell $058B becomes type 2 (mowed)
    JSR FindType4AbovePlayer    ; A450
    LDA #$00                    ; A453
    STA NoMowDraw               ; A455
    STA StepBlocked             ; A458
    LDY TargetCell              ; A45B
    LDA #$02                    ; A45E
    STA CellTypes,Y             ; A460
    RTS                         ; A463
DrawMowedCellAtPlayer:
; queues the 2x2 block at offset $0908 at the cell ($057F-8,$057E-8) the player just left
    LDA TargetY                 ; A464
    SEC                         ; A467
    SBC #$08                    ; A468
    STA MowedBlockRow           ; A46A
    LSR A                       ; A46D
    LSR A                       ; A46E
    LSR A                       ; A46F
    LSR A                       ; A470
    LSR A                       ; A471
    STA $03                     ; A472
    LDA MowedBlockRow           ; A474
    LSR A                       ; A477
    AND #$0F                    ; A478
    ASL A                       ; A47A
    ASL A                       ; A47B
    ASL A                       ; A47C
    ASL A                       ; A47D
    STA MowedBlockRow           ; A47E
    LDA TargetX                 ; A481
    SEC                         ; A484
    SBC #$08                    ; A485
    STA MowedBlockCol           ; A487
    LSR A                       ; A48A
    LSR A                       ; A48B
    STA MowedBlockCol           ; A48C
    LDA MowedBlockCol           ; A48F
    CLC                         ; A492
    ADC MowedBlockRow           ; A493
    STA $02                     ; A496
    LDA #$09                    ; A498
    STA $05                     ; A49A
    LDA #$08                    ; A49C
    STA $04                     ; A49E
    LDA #$02                    ; A4A0
    STA $06                     ; A4A2
    LDA #$02                    ; A4A4
    STA $07                     ; A4A6
    JSR QueueScreenBlockX2      ; A4A8
    RTS                         ; A4AB
B1ED_A4AC:
; data region $3DA4AC-$3DA4AC (table): bank 1ED $A4AC: Y byte of entry 0 of the 4-entry direction offset table $A4AC (Y, X per facing: $00,$10 / $00,$F0 / $10,$00 / $F0,$00), read by LDA $A4AC,Y at $A310 (to TargetY) and $B8A6 (SpawnType2AheadOfObject) with Y = PlayerFacing * 2, right after LDA $A4AD,Y ($A30A, $B8A0) with the same Y; $A4AD of entry 0 is marked read by the recordings and is not a discarded-read address, so Y = 0 occurred there; $A4AC itself is also the discarded read after the RTS at $A4AB, so its own flag is not the evidence
    .byte $00
B1ED_A4AD:
    .byte $10,$00,$F0,$10,$00,$F0,$00
FindType4AbovePlayer:
; searches the type-4 list ($05E7 entries, Y $05FE / X $05E8) for the entry 16 px above ($057F,$057E); if cell $058B - 14 is type 4: flips $05BA, $058F = 1, $05B7 = $058B, CheckSecondType4Above
    LDA #$FF                    ; A4B4
    STA BlockListIndex          ; A4B6
B1ED_A4B9:
    INC BlockListIndex          ; A4B9
    LDA BlockListIndex          ; A4BC
    CMP BlockCount              ; A4BF
    BEQ B1ED_A529               ; A4C2
    LDY BlockListIndex          ; A4C4
    LDA BlockListY,Y            ; A4C7
    CLC                         ; A4CA
    ADC #$10                    ; A4CB
    STA ScratchCell             ; A4CD
    CMP TargetY                 ; A4D0
    BNE B1ED_A4B9               ; A4D3
    LDA BlockListX,Y            ; A4D5
    CMP TargetX                 ; A4D8
    BNE B1ED_A4B9               ; A4DB
    LDA TargetCell              ; A4DD
    SEC                         ; A4E0
    SBC #$0E                    ; A4E1
    STA BlockAboveCell          ; A4E3
    TAY                         ; A4E6
    LDA CellTypes,Y             ; A4E7
    CMP #$04                    ; A4EA
    BNE B1ED_A4B9               ; A4EC
    LDA TargetX                 ; A4EE
    STA ReleaseX                ; A4F1
    LDA TargetY                 ; A4F4
    STA ReleaseY                ; A4F7
    LDA ReleaseAsType13         ; A4FA
    CMP #$01                    ; A4FD
    BEQ B1ED_A515               ; A4FF
    LDA #$01                    ; A501
    STA ReleaseAsType13         ; A503
    LDA #$01                    ; A506
    STA BlockAboveFound         ; A508
    LDA TargetCell              ; A50B
    STA BlockAboveCell          ; A50E
    JSR CheckSecondType4Above   ; A511
    RTS                         ; A514
B1ED_A515:
    LDA #$00                    ; A515
    STA ReleaseAsType13         ; A517
    LDA #$01                    ; A51A
    STA BlockAboveFound         ; A51C
    LDA TargetCell              ; A51F
    STA BlockAboveCell          ; A522
    JSR CheckSecondType4Above   ; A525
    RTS                         ; A528
B1ED_A529:
    RTS                         ; A529
ReleaseType4AsType1Object:
; $05E1 = 1, $05B8 = list index $058C: object type 1 (SpawnType1Slots2to8) 16 px above ($05AB,$05AC), the old place drawn with the mowed block $0908 (QueueBlockAtPixel); with $05C1 set also ReleaseType4AsType15Object
    LDA #$01                    ; A52A
    STA Type1Released           ; A52C
    LDA BlockListIndex          ; A52F
    STA Type1ListIndex          ; A532
    LDA ReleaseX                ; A535
    STA SpawnX                  ; A538
    LDA ReleaseY                ; A53B
    SEC                         ; A53E
    SBC #$10                    ; A53F
    STA SpawnY                  ; A541
    LDA #$00                    ; A544
    STA SpawnYHi                ; A546
    STA SpawnXHi                ; A549
    LDA #$00                    ; A54C
    STA SpawnAction             ; A54E
    JSR SpawnType1Slots2to8     ; A551
    LDA ReleaseX                ; A554
    SEC                         ; A557
    SBC #$08                    ; A558
    STA BlockPixelX             ; A55A
    LDA ReleaseY                ; A55D
    SEC                         ; A560
    SBC #$18                    ; A561
    STA BlockPixelY             ; A563
    LDA #$09                    ; A566
    STA $05                     ; A568
    LDA #$08                    ; A56A
    STA $04                     ; A56C
    JSR QueueBlockAtPixel       ; A56E
    LDA BlockAboveCell          ; A571
    SEC                         ; A574
    SBC #$0E                    ; A575
    STA Type1OldCell            ; A577
    LDA BlockAboveCell          ; A57A
    STA Type1FallCell           ; A57D
    LDA SecondBlockAbove        ; A580
    CMP #$01                    ; A583
    BNE B1ED_A529               ; A585
    JSR ReleaseType4AsType15Object; A587
    LDA #$00                    ; A58A
    STA SecondBlockAbove        ; A58C
    RTS                         ; A58F
ReleaseType4AsType13Object:
; as ReleaseType4AsType1Object with $05E2, $05BE, action 1 and SpawnType13Slots2to8
    LDA #$01                    ; A590
    STA Type13Released          ; A592
    LDA BlockListIndex          ; A595
    STA Type13ListIndex         ; A598
    LDA ReleaseX                ; A59B
    STA SpawnX                  ; A59E
    LDA ReleaseY                ; A5A1
    SEC                         ; A5A4
    SBC #$10                    ; A5A5
    STA SpawnY                  ; A5A7
    LDA #$00                    ; A5AA
    STA SpawnYHi                ; A5AC
    STA SpawnXHi                ; A5AF
    LDA #$01                    ; A5B2
    STA SpawnAction             ; A5B4
    JSR SpawnType13Slots2to8    ; A5B7
    LDA ReleaseX                ; A5BA
    SEC                         ; A5BD
    SBC #$08                    ; A5BE
    STA BlockPixelX             ; A5C0
    LDA ReleaseY                ; A5C3
    SEC                         ; A5C6
    SBC #$18                    ; A5C7
    STA BlockPixelY             ; A5C9
    LDA #$09                    ; A5CC
    STA $05                     ; A5CE
    LDA #$08                    ; A5D0
    STA $04                     ; A5D2
    JSR QueueBlockAtPixel       ; A5D4
    LDA BlockAboveCell          ; A5D7
    SEC                         ; A5DA
    SBC #$0E                    ; A5DB
    STA Type13OldCell           ; A5DD
    LDA BlockAboveCell          ; A5E0
    STA Type13FallCell          ; A5E3
    LDA SecondBlockAbove        ; A5E6
    CMP #$01                    ; A5E9
    BNE B1ED_A5F5               ; A5EB
    JSR ReleaseType4AsType15Object; A5ED
    LDA #$00                    ; A5F0
    STA SecondBlockAbove        ; A5F2
B1ED_A5F5:
    RTS                         ; A5F5
B1ED_A5F6:
; data region $3DA5F6-$3DA5F6 (table): bank 1ED $A5F6: low byte of entry 0 (word $A5F8, the set list) of the group list $A5F6 of object type 1 (type table $A001 entry 1), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A5F7 at $E97A, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A5F5, so its own flag proves nothing
    .addr B1ED_A5F8             ; A5F6
B1ED_A5F8:
    .addr B1ED_A5FA             ; A5F8
B1ED_A5FA:
    .addr B1ED_A604             ; A5FA
    .addr B1ED_A686             ; A5FC
    .addr B1ED_A67C             ; A5FE
    .addr B1ED_A691             ; A600
; data region $3DA602-$3DA603 (table): bank 1ED: entry 4 of the action table at $A5FA (entry 0 of the set table at $A5F8) (5 words up to $A604), read by EVTCVTFun with EVTAction * 2
    .addr LD9F7                 ; A602
B1ED_A604:
    .addr B1ED_A611             ; A604
    .byte $03,$04,$00,$00,$00,$00,$03,$09,$0F,$15
B1ED_A610:
    RTS                         ; A610
B1ED_A611:
    LDA Type1Released           ; A611
    CMP #$01                    ; A614
    BNE B1ED_A63A               ; A616
    LDA PlayerStepDir           ; A618
    CMP #$04                    ; A61B
    BNE B1ED_A62E               ; A61D
    LDA StepFrameCount          ; A61F
    CMP #$04                    ; A622
    BCC B1ED_A610               ; A624
    LDA #$00                    ; A626
    STA Type1Released           ; A628
    JMP B1ED_A63A               ; A62B
B1ED_A62E:
    LDA StepFrameCount          ; A62E
    CMP #$09                    ; A631
    BCC B1ED_A610               ; A633
    LDA #$00                    ; A635
    STA Type1Released           ; A637
B1ED_A63A:
    INC Type1FallTimer          ; A63A
    LDA Type1FallTimer          ; A63D
    CMP #$09                    ; A640
    BCS B1ED_A65A               ; A642
    LDA #$00                    ; A644
    STA ObjSpeedYFrac,X         ; A646
    LDA #$02                    ; A649
    STA ObjSpeedYLo,X           ; A64B
    LDA #$00                    ; A64E
    STA ObjSpeedYHi,X           ; A650
    LDA Type1ListIndex          ; A653
    STA FallListIndexCopy       ; A656
    RTS                         ; A659
B1ED_A65A:
    JSR SettleOrDropType1Object ; A65A
    RTS                         ; A65D
DrawType4BlockAtObject:
; the type-4 block ($098C) at object X's position minus 8 (QueueBlockAtPixel)
    LDA EVTXPosiL,X             ; A65E
    SEC                         ; A661
    SBC #$08                    ; A662
    STA BlockPixelX             ; A664
    LDA EVTYPosiL,X             ; A667
    SEC                         ; A66A
    SBC #$08                    ; A66B
    STA BlockPixelY             ; A66D
    LDA #$09                    ; A670
    STA $05                     ; A672
    LDA #$8C                    ; A674
    STA $04                     ; A676
    JSR QueueBlockAtPixel       ; A678
    RTS                         ; A67B
B1ED_A67C:
; data region $3DA67C-$3DA67C (unused): bank 1ED $A67C: the low byte of the handler word ($A685) of action record $A67C, entry 2 of object type 1's action table $A5FA; the rest of the record is the next line. No type 1 object gets action 2: EVTAction ($0810,X) is written only by InitObject ($ED7A, the spawn record's action byte) and by immediate stores; type 1 is spawned by SpawnType1Slots2to8 $B821 with action 0 ($A54E) or 4 ($D7C6, $D82C); the stores of 2 are LDA #$02 / STA EVTAction,X at $AA49 (PlacePushedBlock $A9F0, called only by FinishBlockPush $A80A from the handler $A836) and at $AAEE (routine $AAD1, called only from the handler $A8B6), both handlers of type 2's action records (action table $A7F6, reached only from type table entry 2), STA EVTAction,Y at $DACE for the object that hit the player with hit class 4 or 6 (type 1 is spawned with class 2, and a class only changes to 0), and the spawn action 2 at $D3E0 for type 6 ($B8E1). No recording read the record or the table word at $A5FE; the byte's only read flag is the dummy read after the RTS at $A67B
    .addr B1ED_A685             ; A67C
    .byte $10,$01,$00,$00,$00,$00,$FF
B1ED_A685:
; data region $3DA685-$3DA685 (unused): bank 1ED: handler $A685 of action record $A67C (word +0), a lone RTS that EVTRunFun's JMP ($0004) would enter; never run: no type 1 object gets action 2 (the line for $3DA67C has the trace); the only word giving $A685 is that record's
    .byte $60
B1ED_A686:
; data region $3DA686-$3DA68E (table): bank 1ED: bytes +0-+8 of action record $A686 (entry 1 of the action table at $A5FA): handler word, ticks, frame count 1, speeds (+4-+7, SetObjectSpeed), 1 frame number (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr B1ED_A690             ; A686
    .byte $10,$01,$00,$00,$00,$00,$FF
; data region $3DA68F-$3DA68F (unused): bank 1ED: a lone RTS ($60) between action record $A686 (ends at $A68E) and its handler $A690 (also an RTS); no branch, jump or pointer reaches $A68F
    .byte $60
B1ED_A690:
; data region $3DA690-$3DA690 (code): bank 1ED: handler $A690 of action record $A686 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $A690-$A690)
    RTS                         ; A690
B1ED_A691:
    .addr B1ED_A69A             ; A691
    .byte $03,$01,$00,$00,$00,$00
; data region $3DA699-$3DA699 (table): bank 1ED: byte +8 of action record $A691 (entry 3 of the action table at $A5FA): handler word, ticks, frame count 1, speeds (+4-+7, SetObjectSpeed), 1 frame number (+8, EVTActFun); read when EVTCVTFun sets up that action
    .byte $FF
B1ED_A69A:
    LDA #$00                    ; A69A
    STA Type1FallTimer          ; A69C
    STA Type13FallTimer         ; A69F
    LDA SecondBlockFound        ; A6A2
    CMP #$00                    ; A6A5
    BEQ B1ED_A6B3               ; A6A7
    LDA #$01                    ; A6A9
    STA BlockBelowRemoved       ; A6AB
    LDA #$00                    ; A6AE
    STA SecondBlockFound        ; A6B0
B1ED_A6B3:
    LDA ReleaseAsType13         ; A6B3
    CMP #$01                    ; A6B6
    BNE B1ED_A6D4               ; A6B8
    LDA #$02                    ; A6BA
    LDY Type13OldCell           ; A6BC
    STA CellTypes,Y             ; A6BF
    LDY Type13ListIndex         ; A6C2
    LDA #$00                    ; A6C5
    STA BlockListX,Y            ; A6C7
    STA BlockListY,Y            ; A6CA
    STA Type13FallTimer         ; A6CD
    JSR ClearObject             ; A6D0
    RTS                         ; A6D3
B1ED_A6D4:
    LDA #$02                    ; A6D4
    LDY Type1OldCell            ; A6D6
    STA CellTypes,Y             ; A6D9
    LDY Type1ListIndex          ; A6DC
    LDA #$00                    ; A6DF
    STA BlockListX,Y            ; A6E1
    STA BlockListY,Y            ; A6E4
    STA Type1FallTimer          ; A6E7
    JSR ClearObject             ; A6EA
    RTS                         ; A6ED
QueueBlockAtPixel:
; 2 x 2 block from screen offset ($04) at the cell of pixel X $058E, Y $058D (QueueScreenBlockX2)
    LDA BlockPixelY             ; A6EE
    LSR A                       ; A6F1
    LSR A                       ; A6F2
    LSR A                       ; A6F3
    LSR A                       ; A6F4
    LSR A                       ; A6F5
    STA $03                     ; A6F6
    LDA BlockPixelY             ; A6F8
    LSR A                       ; A6FB
    AND #$0F                    ; A6FC
    ASL A                       ; A6FE
    ASL A                       ; A6FF
    ASL A                       ; A700
    ASL A                       ; A701
    STA BlockPixelY             ; A702
    LDA BlockPixelX             ; A705
    LSR A                       ; A708
    LSR A                       ; A709
    STA BlockPixelX             ; A70A
    LDA BlockPixelX             ; A70D
    CLC                         ; A710
    ADC BlockPixelY             ; A711
    STA $02                     ; A714
    LDA #$02                    ; A716
    STA $06                     ; A718
    LDA #$02                    ; A71A
    STA $07                     ; A71C
    JSR QueueScreenBlockX2      ; A71E
    RTS                         ; A721
SettleOrDropType1Object:
; released type-1 object after a 16 px fall: if cell $0590 + 14 is mowed it falls one more cell (action 0), else cell $0590 = type 4, its old cell $05B6 = 2, sound $16, list entry $05B8 = its X/Y, DrawType4BlockAtObject, ClearObject
    LDA Type1FallCell           ; A722
    CLC                         ; A725
    ADC #$0E                    ; A726
    STA Type1BelowCell          ; A728
    LDY Type1BelowCell          ; A72B
    LDA CellTypes,Y             ; A72E
    CMP #$02                    ; A731
    BEQ B1ED_A765               ; A733
    LDA #$04                    ; A735
    LDY Type1FallCell           ; A737
    STA CellTypes,Y             ; A73A
    LDA #$02                    ; A73D
    LDY Type1OldCell            ; A73F
    STA CellTypes,Y             ; A742
    LDA #$16                    ; A745
    STA SndRequest              ; A747
    LDY Type1ListIndex          ; A74A
    LDA EVTXPosiL,X             ; A74D
    STA BlockListX,Y            ; A750
    LDA EVTYPosiL,X             ; A753
    STA BlockListY,Y            ; A756
    JSR DrawType4BlockAtObject  ; A759
    JSR ClearObject             ; A75C
    LDA #$00                    ; A75F
    STA Type1FallTimer          ; A761
    RTS                         ; A764
B1ED_A765:
    LDA #$02                    ; A765
    LDY Type1OldCell            ; A767
    STA CellTypes,Y             ; A76A
    LDA Type1FallCell           ; A76D
    CLC                         ; A770
    ADC #$0E                    ; A771
    STA Type1FallCell           ; A773
    LDA #$00                    ; A776
    STA Type1FallTimer          ; A778
    STA EVTAction,X             ; A77B
    LDA EVTConvert,X            ; A77E
    AND #$8F                    ; A781
    ORA #$80                    ; A783
    STA EVTConvert,X            ; A785
    RTS                         ; A788
SettleOrDropType13Object:
; released type-$0D object (ReleaseType4AsType13Object) after a fall: as SettleOrDropType1Object with cells $05BD/$05BB/$05BC, list entry $05BE and $05B9; when it falls on, action 1
    LDA Type13FallCell          ; A789
    CLC                         ; A78C
    ADC #$0E                    ; A78D
    STA Type13BelowCell         ; A78F
    LDY Type13BelowCell         ; A792
    LDA CellTypes,Y             ; A795
    CMP #$02                    ; A798
    BEQ B1ED_A7CC               ; A79A
    LDA #$04                    ; A79C
    LDY Type13FallCell          ; A79E
    STA CellTypes,Y             ; A7A1
    LDA #$02                    ; A7A4
    LDY Type13OldCell           ; A7A6
    STA CellTypes,Y             ; A7A9
    LDA #$16                    ; A7AC
    STA SndRequest              ; A7AE
    LDY Type13ListIndex         ; A7B1
    LDA EVTXPosiL,X             ; A7B4
    STA BlockListX,Y            ; A7B7
    LDA EVTYPosiL,X             ; A7BA
    STA BlockListY,Y            ; A7BD
    JSR DrawType4BlockAtObject  ; A7C0
    JSR ClearObject             ; A7C3
    LDA #$00                    ; A7C6
    STA Type13FallTimer         ; A7C8
    RTS                         ; A7CB
B1ED_A7CC:
    LDA #$02                    ; A7CC
    LDY Type13OldCell           ; A7CE
    STA CellTypes,Y             ; A7D1
    LDA Type13FallCell          ; A7D4
    CLC                         ; A7D7
    ADC #$0E                    ; A7D8
    STA Type13FallCell          ; A7DA
    LDA #$00                    ; A7DD
    STA Type13FallTimer         ; A7DF
    LDA #$01                    ; A7E2
    STA EVTAction,X             ; A7E4
    LDA EVTConvert,X            ; A7E7
    AND #$8F                    ; A7EA
    ORA #$80                    ; A7EC
    STA EVTConvert,X            ; A7EE
    RTS                         ; A7F1
B1ED_A7F2:
; data region $3DA7F2-$3DA7F2 (table): bank 1ED $A7F2: low byte of entry 0 (word $A7F4, the set list) of the group list $A7F2 of object type 2 (type table $A001 entry 2), read by EVTCVTFun $E975 (LDA ($02),Y with Y = 0 after adding 2 * (ObjAnimSet >> 4) = 0) just before the high byte $A7F3 at $E97A, which the recordings mark as read (not a discarded-read address); this byte is also the discarded read after the RTS at $A7F1, so its own flag proves nothing
    .addr B1ED_A7F4             ; A7F2
B1ED_A7F4:
    .addr B1ED_A7F6             ; A7F4
B1ED_A7F6:
    .addr B1ED_A7FE             ; A7F6
    .addr B1ED_A880             ; A7F8
; data region $3DA7FA-$3DA7FD (table): bank 1ED: entries 2-3 of the action table at $A7F6 (entry 0 of the set table at $A7F4) (4 words up to $A7FE), read by EVTCVTFun with EVTAction * 2
    .addr B1ED_A8AA             ; A7FA
    .addr B1ED_A8D4             ; A7FC
B1ED_A7FE:
    .addr B1ED_A836             ; A7FE
    .byte $08,$04,$00,$00,$00,$00,$03
; data region $3DA807-$3DA809 (table): bank 1ED: bytes +9-+11 of action record $A7FE (entry 0 of the action table at $A7F6): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .byte $09,$0F,$15
FinishBlockPush:
; pushed block (object type 2): position into $05C4/$05C5, FindCellAtXY05C4, PlacePushedBlock
    LDA EVTXPosiL,X             ; A80A
    STA PushedBlockX            ; A80D
    LDA EVTYPosiL,X             ; A810
    STA PushedBlockY            ; A813
    LDA #$FF                    ; A816
    STA PushCell                ; A818
    JSR FindCellAtXY05C4        ; A81B
    JSR PlacePushedBlock        ; A81E
    RTS                         ; A821
B1ED_A822:
    LDA #$00                    ; A822
    STA PushDir                 ; A824
    LDA #$00                    ; A827
    STA PushStepTimer           ; A829
    JSR StopObjectY             ; A82C
    JSR StopObjectX             ; A82F
    JSR FinishBlockPush         ; A832
    RTS                         ; A835
B1ED_A836:
    LDA PushDir                 ; A836
    CMP #$01                    ; A839
    BNE B1ED_A822               ; A83B
    INC PushStepTimer           ; A83D
    LDA PushStepTimer           ; A840
    CMP #$09                    ; A843
    BEQ B1ED_A822               ; A845
    LDA PlayerStepDir           ; A847
    AND #$03                    ; A84A
    JSR JumpTableA              ; A84C
; data region $3DA84F-$3DA850 (table): bank 1ED: entry 0 (PushedBlockNoMove) of the JumpTableA table at $A84F (3 words up to PushedBlockNoMove $A855), read with PlayerStepDir & 3
    .word PushedBlockNoMove     ; A84F
    .word SetPushedBlockSpeedLeft; A851
    .word SetPushedBlockSpeedRight; A853
PushedBlockNoMove:
; JumpTableA entry 0 of the pushed-block handler ($A836) on $057A & 3: RTS
    RTS                         ; A855
SetPushedBlockSpeedLeft:
; entry 1 ($057A = 1, left): $05AF = 0, X speed $0940/$0950/$0960 = -2
    LDA #$00                    ; A856
    STA PushDirection           ; A858
    LDA #$00                    ; A85B
    STA ObjSpeedXFrac,X         ; A85D
    LDA #$FE                    ; A860
    STA ObjSpeedXLo,X           ; A862
    LDA #$FF                    ; A865
    STA ObjSpeedXHi,X           ; A867
    RTS                         ; A86A
SetPushedBlockSpeedRight:
; entry 2 (right): $05AF = 1, X speed +2
    LDA #$01                    ; A86B
    STA PushDirection           ; A86D
    LDA #$00                    ; A870
    STA ObjSpeedXFrac,X         ; A872
    LDA #$02                    ; A875
    STA ObjSpeedXLo,X           ; A877
    LDA #$00                    ; A87A
    STA ObjSpeedXHi,X           ; A87C
    RTS                         ; A87F
B1ED_A880:
; data region $3DA880-$3DA880 (table): bank 1ED $A880: low byte of the handler word $A88C at +0 of action record $A880 (object type 2, group 0, set 0, action 1: entry 1 of action list $A7F6), read by EVTCVTFun $E9A7 (LDA ($04),Y with Y = 0, stored to ObjHandlerLo) just before the high byte $A881 at $E9AD; the record is used in recorded play (its +1 to +3 bytes, none of them a discarded-read address, are marked read there by the same EVTCVTFun pass, and its handler $A88C runs), so this byte is really read; it is also the discarded read after the RTS at $A87F, which is why its own flag proves nothing
    .addr B1ED_A88C             ; A880
    .byte $03,$04,$00,$00,$00,$00,$03,$09,$0F
; data region $3DA88B-$3DA88B (table): bank 1ED: byte +11 of action record $A880 (entry 1 of the action table at $A7F6): handler word, ticks, frame count 4, speeds (+4-+7, SetObjectSpeed), 4 frame numbers (+8, EVTActFun); read when EVTCVTFun sets up that action
    .byte $15
B1ED_A88C:
    INC FallStepTimer           ; A88C
    LDA FallStepTimer           ; A88F
    CMP #$09                    ; A892
    BCS B1ED_A8A6               ; A894
    LDA #$00                    ; A896
    STA ObjSpeedYFrac,X         ; A898
    LDA #$02                    ; A89B
    STA ObjSpeedYLo,X           ; A89D
    LDA #$00                    ; A8A0
    STA ObjSpeedYHi,X           ; A8A2
    RTS                         ; A8A5
B1ED_A8A6:
    JSR SettleOrDropFallingBlock; A8A6
    RTS                         ; A8A9
B1ED_A8AA:
; data region $3DA8AA-$3DA8AA (table): bank 1ED $A8AA: first byte (low byte of the handler word $A8B6) of the action-2 record $A8AA of object type 2, entry 2 of its action list $A7F6, read by EVTCVTFun (LDA ($04),Y with Y = 0, stored to the handler pointer) just before the high byte $A8AB; action 2 is given to a type-2 object by PlacePushedBlock ($A9F0: LDA #$02 / STA EVTAction,X at $AA49/$AA4B when the cell below is mowed), which the type's handler code calls at $A81E; the rest of the record is noted at $A8AB; that did not happen in the recordings, and its only flag in the recordings is the discarded read after the RTS at $A8A9
    .addr B1ED_A8B6             ; A8AA
    .byte $03,$04,$00,$00,$00,$00,$03,$09,$0F,$15
B1ED_A8B6:
; data region $3DA8B6-$3DA8D3 (code): bank 1ED: handler $A8B6 of action record $A8AA (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $A8B6-$A8D3)
    INC PushFallTimerB          ; A8B6
    LDA PushFallTimerB          ; A8B9
    CMP #$09                    ; A8BC
    BCS B1ED_A8D0               ; A8BE
    LDA #$00                    ; A8C0
    STA ObjSpeedYFrac,X         ; A8C2
    LDA #$02                    ; A8C5
    STA ObjSpeedYLo,X           ; A8C7
    LDA #$00                    ; A8CA
    STA ObjSpeedYHi,X           ; A8CC
    RTS                         ; A8CF
B1ED_A8D0:
    JSR SettleOrDropFallingBlockB; A8D0
    RTS                         ; A8D3
B1ED_A8D4:
; data region $3DA8D4-$3DA8DC (table): bank 1ED: bytes +0-+8 of action record $A8D4 (entry 3 of the action table at $A7F6): handler word, ticks, frame count 1, speeds (+4-+7, SetObjectSpeed), 1 frame number (+8, EVTActFun); read when EVTCVTFun sets up that action
    .addr B1ED_A8DD             ; A8D4
    .byte $08,$01,$00,$00,$00,$00,$FF
B1ED_A8DD:
; data region $3DA8DD-$3DA8E0 (code): bank 1ED: handler $A8DD of action record $A8D4 (word +0), run through EVTRunFun's JMP ($0004); decodes to RTS (bytes $A8DD-$A8E0)
    JSR ClearObject             ; A8DD
    RTS                         ; A8E0
B1ED_A8E1:
; data region $3DA8E1-$3DA8E1 (table): first byte of a data block right after an RTS: the word at file $3DA007 points to it; it was read in recordings in which that RTS never ran, so this is not the discarded read after an RTS
    .addr B1ED_A8E3             ; A8E1
B1ED_A8E3:
    .addr B1ED_A8E5             ; A8E3
B1ED_A8E5:
    .addr B1ED_A8E7             ; A8E5
B1ED_A8E7:
    .addr B1ED_A8F5             ; A8E7
    .byte $10,$06,$00,$00,$00,$00,$4A,$4B,$4C,$4D,$4E,$4F
B1ED_A8F5:
    RTS                         ; A8F5
FindCellAtXY05C4:
; $05BF = index of the cell whose coordinates (tables $B2AF/$B2B0, $B3AB/$B3AC past 126) are X $05C4, Y $05C5
    INC PushCell                ; A8F6
    LDA PushCell                ; A8F9
    CMP #$7E                    ; A8FC
    BCS B1ED_A916               ; A8FE
    LDA PushCell                ; A900
    ASL A                       ; A903
    TAY                         ; A904
    LDA B1ED_B2B0,Y             ; A905
    CMP PushedBlockX            ; A908
    BNE FindCellAtXY05C4        ; A90B
    LDA B1ED_B2AF,Y             ; A90D
    CMP PushedBlockY            ; A910
    BNE FindCellAtXY05C4        ; A913
    RTS                         ; A915
B1ED_A916:
    LDA PushCell                ; A916
    SEC                         ; A919
    SBC #$7E                    ; A91A
    STA PushCellScan            ; A91C
    LDA PushCellScan            ; A91F
    ASL A                       ; A922
    TAY                         ; A923
    LDA B1ED_B3AC,Y             ; A924
; data region $3DA927-$3DA934 (code): bank 1ED: the rest of the routine at $A916 after the decoded LDA $B3AC,Y at $A924, which falls into it: CMP $05C4 / BNE $A8F6 / LDA $B3AB,Y / CMP $05C5 / BNE $A8F6 / RTS
    CMP PushedBlockX            ; A927
    BNE FindCellAtXY05C4        ; A92A
    LDA B1ED_B3AB,Y             ; A92C
    CMP PushedBlockY            ; A92F
    BNE FindCellAtXY05C4        ; A932
    RTS                         ; A934
FindType4AtPosition:
; $05C6 = index of the type-4 list entry at Y $05C3, X $05C2 ($05E7 when there is none)
    LDA #$FF                    ; A935
    STA FindResult              ; A937
B1ED_A93A:
    INC FindResult              ; A93A
    LDA FindResult              ; A93D
    CMP BlockCount              ; A940
    BEQ B1ED_A958               ; A943
    LDY FindResult              ; A945
    LDA BlockListY,Y            ; A948
    CMP SpawnedBlockY           ; A94B
    BNE B1ED_A93A               ; A94E
    LDA BlockListX,Y            ; A950
    CMP SpawnedBlockX           ; A953
    BNE B1ED_A93A               ; A956
B1ED_A958:
    RTS                         ; A958
CheckPushDestination:
; cell beside the target in the move direction ($05B3 1 left, else right) into $05BF; $05C6 = 1 if it is mowed (CheckCellMowed), 0 at the field edge (X $28/$D8)
    LDA PushDir                 ; A959
    CMP #$01                    ; A95C
    BEQ B1ED_A974               ; A95E
    LDA EVTXPosiL,X             ; A960
    CMP #$D8                    ; A963
    BEQ B1ED_A996               ; A965
    LDA TargetCell              ; A967
    CLC                         ; A96A
    ADC #$01                    ; A96B
    STA PushCell                ; A96D
    JSR CheckCellMowed          ; A970
    RTS                         ; A973
B1ED_A974:
    LDA EVTXPosiL,X             ; A974
    CMP #$28                    ; A977
    BEQ B1ED_A996               ; A979
    LDA TargetCell              ; A97B
    SEC                         ; A97E
    SBC #$01                    ; A97F
    STA PushCell                ; A981
    JSR CheckCellMowed          ; A984
    RTS                         ; A987
CheckCellMowed:
; A = cell: $05C6 = 1 if $066D[cell] is type 2, else 0
    TAY                         ; A988
    LDA CellTypes,Y             ; A989
    CMP #$02                    ; A98C
    BNE B1ED_A996               ; A98E
    LDA #$01                    ; A990
    STA FindResult              ; A992
    RTS                         ; A995
B1ED_A996:
    LDA #$00                    ; A996
    STA FindResult              ; A998
    RTS                         ; A99B
DrawPushedBlockMove:
; mowed block $0908 at the cell the object left (X - 24, or X + 8 when $057A = 1), then DrawType4BlockAtObject_2
    LDA EVTXPosiL,X             ; A99C
    SEC                         ; A99F
    SBC #$18                    ; A9A0
    STA BlockPixelX             ; A9A2
    LDA EVTYPosiL,X             ; A9A5
    SEC                         ; A9A8
    SBC #$08                    ; A9A9
    STA BlockPixelY             ; A9AB
    STA PushCellScan            ; A9AE
    LDA PlayerStepDir           ; A9B1
    CMP #$01                    ; A9B4
    BNE B1ED_A9C7               ; A9B6
    LDA EVTXPosiL,X             ; A9B8
    CLC                         ; A9BB
    ADC #$08                    ; A9BC
    STA BlockPixelX             ; A9BE
    LDA PushCellScan            ; A9C1
    STA BlockPixelY             ; A9C4
B1ED_A9C7:
    LDA #$09                    ; A9C7
    STA $05                     ; A9C9
    LDA #$08                    ; A9CB
    STA $04                     ; A9CD
    JSR QueueBlockAtPixel       ; A9CF
DrawType4BlockAtObject_2:
; byte-identical copy of DrawType4BlockAtObject: block $098C at object X's position minus 8
    LDA EVTXPosiL,X             ; A9D2
    SEC                         ; A9D5
    SBC #$08                    ; A9D6
    STA BlockPixelX             ; A9D8
    LDA EVTYPosiL,X             ; A9DB
    SEC                         ; A9DE
    SBC #$08                    ; A9DF
    STA BlockPixelY             ; A9E1
    LDA #$09                    ; A9E4
    STA $05                     ; A9E6
    LDA #$8C                    ; A9E8
    STA $04                     ; A9EA
    JSR QueueBlockAtPixel       ; A9EC
    RTS                         ; A9EF
PlacePushedBlock:
; two alternating slots ($0575): cell below $05BF + 14 into $0623 or $0574; mowed below: the object falls (action 1 or 2); else sound $16, cell $05BF = type 4, DrawPushedBlockMove, list entry $05C6 = its X/Y, ClearObject
    LDA PushSlotToggle          ; A9F0
    CMP #$00                    ; A9F3
    BEQ B1ED_AA28               ; A9F5
    LDA #$00                    ; A9F7
    STA PushSlotToggle          ; A9F9
    LDA FindResult              ; A9FC
    STA FallingBlockListIndex   ; A9FF
    LDA PushCell                ; AA02
    CLC                         ; AA05
    ADC #$0E                    ; AA06
    STA FallingBlockCell        ; AA08
    TAY                         ; AA0B
    LDA CellTypes,Y             ; AA0C
    CMP #$02                    ; AA0F
    BNE B1ED_AA59               ; AA11
    LDA #$00                    ; AA13
    STA FallStepTimer           ; AA15
    LDA #$01                    ; AA18
    STA EVTAction,X             ; AA1A
    LDA EVTConvert,X            ; AA1D
    AND #$8F                    ; AA20
    ORA #$80                    ; AA22
    STA EVTConvert,X            ; AA24
    RTS                         ; AA27
B1ED_AA28:
    LDA FindResult              ; AA28
    STA PushListIndexB          ; AA2B
    LDA #$01                    ; AA2E
    STA PushSlotToggle          ; AA30
    LDA PushCell                ; AA33
    CLC                         ; AA36
    ADC #$0E                    ; AA37
    STA PushDropCellB           ; AA39
    TAY                         ; AA3C
    LDA CellTypes,Y             ; AA3D
    CMP #$02                    ; AA40
    BNE B1ED_AA59               ; AA42
    LDA #$00                    ; AA44
    STA PushFallTimerB          ; AA46
    LDA #$02                    ; AA49
    STA EVTAction,X             ; AA4B
    LDA EVTConvert,X            ; AA4E
    AND #$8F                    ; AA51
    ORA #$80                    ; AA53
    STA EVTConvert,X            ; AA55
    RTS                         ; AA58
B1ED_AA59:
    LDA #$16                    ; AA59
    STA SndRequest              ; AA5B
    LDY PushCell                ; AA5E
    LDA #$04                    ; AA61
    STA CellTypes,Y             ; AA63
    JSR DrawPushedBlockMove     ; AA66
    LDY FindResult              ; AA69
    LDA EVTXPosiL,X             ; AA6C
    STA BlockListX,Y            ; AA6F
    LDA EVTYPosiL,X             ; AA72
    STA BlockListY,Y            ; AA75
    JSR ClearObject             ; AA78
    RTS                         ; AA7B
SettleOrDropFallingBlock:
; falling pushed block (cell $0623): mowed cell below: one more cell (action 1); else sound $16, cell = type 4, DrawType4BlockAtObject_2, list entry $0577 = its X/Y, ClearObject
    LDA FallingBlockCell        ; AA7C
    CLC                         ; AA7F
    ADC #$0E                    ; AA80
    STA FallingBlockCell        ; AA82
    TAY                         ; AA85
    LDA CellTypes,Y             ; AA86
    CMP #$02                    ; AA89
    BNE B1ED_AAA2               ; AA8B
    LDA #$00                    ; AA8D
    STA FallStepTimer           ; AA8F
    LDA #$01                    ; AA92
    STA EVTAction,X             ; AA94
    LDA EVTConvert,X            ; AA97
    AND #$8F                    ; AA9A
    ORA #$80                    ; AA9C
    STA EVTConvert,X            ; AA9E
    RTS                         ; AAA1
B1ED_AAA2:
    LDA #$16                    ; AAA2
    STA SndRequest              ; AAA4
    LDA #$00                    ; AAA7
    STA FallStepTimer           ; AAA9
    LDA FallingBlockCell        ; AAAC
    SEC                         ; AAAF
    SBC #$0E                    ; AAB0
    STA FallingBlockCell        ; AAB2
    TAY                         ; AAB5
    LDA #$04                    ; AAB6
    STA CellTypes,Y             ; AAB8
    JSR DrawType4BlockAtObject_2; AABB
    LDY FallingBlockListIndex   ; AABE
    LDA EVTXPosiL,X             ; AAC1
    STA BlockListX,Y            ; AAC4
    LDA EVTYPosiL,X             ; AAC7
    STA BlockListY,Y            ; AACA
    JSR ClearObject             ; AACD
    RTS                         ; AAD0
SettleOrDropFallingBlockB:
; as SettleOrDropFallingBlock for the second pushed block (cell $0574, timer $0576, list entry PushListIndexB): when it falls on, action 2; also stops at the end of the cell table ($8D)
; data region $3DAAD1-$3DAAD1 (code): bank 1ED $AAD1: opcode byte of LDA $0574, the first instruction of the routine $AAD1 (LDA $0574, CLC, ADC #$0E, STA $0574, CMP #$8D, BCS $AAFE, ...; the rest is noted at $AAD2), called by JSR $AAD1 at $A8D0 in the handler $A8B6 of the action-2 record $A8AA of object type 2 (the pair $D1,$AA at $A8D1 is that operand); the handler did not run in the recordings, and its only flag in the recordings is the discarded read after the RTS at $AAD0
    LDA PushDropCellB           ; AAD1
    CLC                         ; AAD4
    ADC #$0E                    ; AAD5
    STA PushDropCellB           ; AAD7
    CMP #$8D                    ; AADA
    BCS B1ED_AAFE               ; AADC
    LDA PushDropCellB           ; AADE
    TAY                         ; AAE1
    LDA CellTypes,Y             ; AAE2
    CMP #$02                    ; AAE5
    BNE B1ED_AAFE               ; AAE7
    LDA #$00                    ; AAE9
    STA PushFallTimerB          ; AAEB
    LDA #$02                    ; AAEE
    STA EVTAction,X             ; AAF0
    LDA EVTConvert,X            ; AAF3
    AND #$8F                    ; AAF6
    ORA #$80                    ; AAF8
    STA EVTConvert,X            ; AAFA
    RTS                         ; AAFD
B1ED_AAFE:
    LDA #$16                    ; AAFE
    STA SndRequest              ; AB00
    LDA PushDropCellB           ; AB03
    SEC                         ; AB06
    SBC #$0E                    ; AB07
    STA PushDropCellB           ; AB09
    TAY                         ; AB0C
    LDA #$04                    ; AB0D
    STA CellTypes,Y             ; AB0F
    JSR DrawType4BlockAtObject_2; AB12
    LDY PushListIndexB          ; AB15
    LDA EVTXPosiL,X             ; AB18
    STA BlockListX,Y            ; AB1B
    LDA EVTYPosiL,X             ; AB1E
    STA BlockListY,Y            ; AB21
    JSR ClearObject             ; AB24
    RTS                         ; AB27
CheckSecondType4Above:
; cell $05B7 - 28: if type 4 and the cell above it is type 4 too, $05C8 = 2; else that cell becomes type 2 ($0622) and FindType4TwoAbovePlayer
    LDA BlockAboveCell          ; AB28
    SEC                         ; AB2B
    SBC #$1C                    ; AB2C
    STA TwoAboveCell            ; AB2E
    TAY                         ; AB31
    LDA CellTypes,Y             ; AB32
    CMP #$04                    ; AB35
    BEQ B1ED_AB3A               ; AB37
    RTS                         ; AB39
B1ED_AB3A:
    LDA #$00                    ; AB3A
    STA PlayerStepEnded         ; AB3C
    LDA TwoAboveCell            ; AB3F
    SEC                         ; AB42
    SBC #$0E                    ; AB43
    STA ScratchCell             ; AB45
    TAY                         ; AB48
    LDA CellTypes,Y             ; AB49
    CMP #$04                    ; AB4C
    BEQ B1ED_AB62               ; AB4E
    LDA TwoAboveCell            ; AB50
    STA TwoAboveMowCell         ; AB53
    LDY TwoAboveMowCell         ; AB56
    LDA #$02                    ; AB59
    STA CellTypes,Y             ; AB5B
    JSR FindType4TwoAbovePlayer ; AB5E
    RTS                         ; AB61
B1ED_AB62:
    LDA #$02                    ; AB62
    STA PlayerHitCount          ; AB64
    RTS                         ; AB67
FindType4TwoAbovePlayer:
; searches the type-4 list for the entry 32 px above ($057F,$057E); found: $05C1 = $0625 = 1 (index in $05B1)
    LDA #$FF                    ; AB68
    STA BlockListIndex2         ; AB6A
B1ED_AB6D:
    INC BlockListIndex2         ; AB6D
    LDA BlockListIndex2         ; AB70
    CMP BlockCount              ; AB73
    BEQ B1ED_ABE1               ; AB76
    LDY BlockListIndex2         ; AB78
    LDA BlockListY,Y            ; AB7B
    CLC                         ; AB7E
    ADC #$20                    ; AB7F
    STA ScratchCell             ; AB81
    CMP TargetY                 ; AB84
    BNE B1ED_AB6D               ; AB87
    LDA BlockListX,Y            ; AB89
    CMP TargetX                 ; AB8C
    BNE B1ED_AB6D               ; AB8F
    LDA #$01                    ; AB91
    STA SecondBlockAbove        ; AB93
    LDA #$01                    ; AB96
    STA SecondBlockFound        ; AB98
    RTS                         ; AB9B
ReleaseType4AsType15Object:
; $05E3 = 1: type-4 list entry $05B1 becomes object type $0F (SpawnType15Slots2to8) at its position; the place is drawn with the mowed block
    LDA #$01                    ; AB9C
    STA Type15Released          ; AB9E
    LDY BlockListIndex2         ; ABA1
    LDA BlockListY,Y            ; ABA4
    STA SpawnY                  ; ABA7
    LDA BlockListX,Y            ; ABAA
    STA SpawnX                  ; ABAD
    LDA #$00                    ; ABB0
    STA SpawnYHi                ; ABB2
    STA SpawnXHi                ; ABB5
    LDA #$00                    ; ABB8
    STA SpawnAction             ; ABBA
    JSR SpawnType15Slots2to8    ; ABBD
    LDY BlockListIndex2         ; ABC0
    LDA BlockListX,Y            ; ABC3
    SEC                         ; ABC6
    SBC #$08                    ; ABC7
    STA BlockPixelX             ; ABC9
    LDA BlockListY,Y            ; ABCC
    SEC                         ; ABCF
    SBC #$08                    ; ABD0
    STA BlockPixelY             ; ABD2
    LDA #$09                    ; ABD5
    STA $05                     ; ABD7
    LDA #$08                    ; ABD9
    STA $04                     ; ABDB
    JSR QueueBlockAtPixel       ; ABDD
    RTS                         ; ABE0
B1ED_ABE1:
    RTS                         ; ABE1
RunStateMachine:
; stirs RandomNext while Left/Right held, then JumpTableA on the high nibble of StateMajor (as RunStateMachine in Fire Fight)
    LDA PadHeld                 ; ABE2
    AND #$03                    ; ABE4
    BEQ B1ED_ABEB               ; ABE6
    JSR RandomNext              ; ABE8
B1ED_ABEB:
    LDA StateMajor              ; ABEB
    LSR A                       ; ABED
    LSR A                       ; ABEE
    LSR A                       ; ABEF
    LSR A                       ; ABF0
    JSR JumpTableA              ; ABF1
    .word StateMajor0           ; ABF4
    .word StateMajor1           ; ABF6
    .word StateMajor2           ; ABF8
    .word StateMajor3           ; ABFA
    .word StateMajor4           ; ABFC
    .word StateMajor5           ; ABFE
    .word StateMajor6           ; AC00
StateMajor0:
    LDA #$88                    ; AC02
    STA PPUCTRL_Shadow          ; AC04
    LDA PPUMASK_Shadow          ; AC06
    ORA #$1E                    ; AC08
    STA PPUMASK_Shadow          ; AC0A
    LDA #$48                    ; AC0C
    STA Reg2010_Shadow          ; AC0E
    LDA #$01                    ; AC10
    STA Reg4106_Shadow          ; AC12
    JSR ClearAllObjects         ; AC14
    LDA #$10                    ; AC17
    JSR SetStateMajor           ; AC19
    RTS                         ; AC1C
StateMajor1:
    LDA #$00                    ; AC1D
    STA StageStartNametable     ; AC1F
    LDA #$00                    ; AC21
    STA StageStartScrollY       ; AC23
    STA StageStartScrollX       ; AC25
    LDA #$00                    ; AC27
    STA StageNumber             ; AC29
    JSR LoadStage               ; AC2B
    JSR BiosKeyFun              ; AC2E
    LDA #$02                    ; AC31
    STA SndRequest              ; AC33
    LDA #$01                    ; AC36
    STA CellLoopIndex           ; AC38
    LDA #$00                    ; AC3B
    STA CellScanIndex           ; AC3D
    LDA #$02                    ; AC40
    STA CellIndex               ; AC42
    LDA #$C0                    ; AC45
    STA SpawnY                  ; AC47
    LDA #$00                    ; AC4A
    STA SpawnYHi                ; AC4C
    STA SpawnX                  ; AC4F
    STA SpawnXHi                ; AC52
    LDA #$04                    ; AC55
    STA SpawnType               ; AC57
    JSR SpawnPlayer             ; AC5A
    LDA #$C8                    ; AC5D
    STA SpawnY                  ; AC5F
    LDA #$00                    ; AC62
    STA SpawnYHi                ; AC64
    STA SpawnXHi                ; AC67
    STA Type11SpawnCount        ; AC6A
    LDA #$38                    ; AC6D
    STA SpawnX                  ; AC6F
    JSR SpawnType11Slots2to8    ; AC72
    LDA #$00                    ; AC75
    STA ScoreDigits             ; AC77
    STA ScoreDigits+1           ; AC7A
    STA ScoreDigits+2           ; AC7D
    STA ScoreDigits+3           ; AC80
    LDA #$02                    ; AC83
    STA LivesLeft               ; AC85
    LDA #$FF                    ; AC88
    STA Level                   ; AC8A
    LDA #$60                    ; AC8D
    JSR SetStateMajor           ; AC8F
    RTS                         ; AC92
; data region $3DAC93-$3DAC93 (unused): bank 1ED $AC93: a second RTS ($60) directly after the RTS at $AC92 that ends the routine before it, followed by StateMajor6 (an RTS at $AC94, which the recordings execute); control cannot fall into it (the byte before is an RTS) and no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 1E8-1EF gives $AC93 and no branch targets it; its only flag in the recordings is the discarded read after the RTS at $AC92
    .byte $60
StateMajor6:
    RTS                         ; AC94
StateMajor2:
    LDA #$FF                    ; AC95
    STA GemsTakenDigits         ; AC97
    STA GemsTakenDigits+1       ; AC9A
    LDA #$00                    ; AC9D
    STA StageStartNametable     ; AC9F
    LDA #$00                    ; ACA1
    STA StageStartScrollY       ; ACA3
    STA StageStartScrollX       ; ACA5
    LDA #$01                    ; ACA7
    STA StageNumber             ; ACA9
    JSR LoadStage               ; ACAB
    JSR DrawLevelNumber         ; ACAE
    JSR DrawStatusIcon06AC      ; ACB1
    LDA #$00                    ; ACB4
    STA CellLoopIndex           ; ACB6
    STA Type13FallTimer         ; ACB9
    STA StepFrameCount          ; ACBC
    STA Type1FallTimer          ; ACBF
    STA Type15FallTimer         ; ACC2
    STA MowerStepTimer          ; ACC5
    STA StepFrameCount          ; ACC8
    STA Mower2StepTimer         ; ACCB
    STA ReleaseAboveTimer       ; ACCE
    STA Type15RowBehind         ; ACD1
    STA SecondBlockFound        ; ACD4
    STA PlayerStepEnded         ; ACD7
B1ED_ACDA:
    LDY CellLoopIndex           ; ACDA
    LDA #$00                    ; ACDD
    STA CellTypes,Y             ; ACDF
    INC CellLoopIndex           ; ACE2
    LDA CellLoopIndex           ; ACE5
    CMP #$8D                    ; ACE8
    BNE B1ED_ACDA               ; ACEA
    LDA #$00                    ; ACEC
    STA CellLoopIndex           ; ACEE
    STA PlayerStepDir           ; ACF1
    STA CellCovered             ; ACF4
    STA CellIndex               ; ACF7
    STA CellScanIndex           ; ACFA
    STA PushStepTimer           ; ACFD
    STA ReleaseAsType13         ; AD00
    STA Type15FallTimer         ; AD03
    STA FallListIndexCopy       ; AD06
    STA BlockBelowRemoved       ; AD09
    STA BlockAboveFound         ; AD0C
    STA LevelEndState           ; AD0F
    STA SecondsPlayed           ; AD12
    STA PlayerHitFlag           ; AD15
    STA PlayerHitCount          ; AD18
    STA ExitDelay               ; AD1B
    LDA #$3B                    ; AD1E
    STA ClockFrameCounter       ; AD20
    LDA #$01                    ; AD23
    STA PushSlotToggle          ; AD25
    JSR DecrementGemsLeft       ; AD28
    JSR DecrementGemsLeftTens   ; AD2B
    JSR IncrementGemsTaken      ; AD2E
    JSR IncrementGemsTakenTens  ; AD31
    JSR DrawCounterDigit05D8    ; AD34
    JSR RedrawCounterDigit05D9  ; AD37
    JSR RedrawCounterDigit05DA  ; AD3A
    JSR RedrawCounterDigit05DB  ; AD3D
    JSR CountDownClock          ; AD40
    JSR CountDownClockTens      ; AD43
    JSR CountDownClockMinutes   ; AD46
    LDA Level                   ; AD49
    AND #$07                    ; AD4C
    JSR JumpTableA              ; AD4E
    .word SetUpLevelCells0      ; AD51
    .word SetUpLevelCells1      ; AD53
    .word SetUpLevelCells2      ; AD55
    .word SetUpLevelCells3      ; AD57
    .word SetUpLevelCells4      ; AD59
SetUpLevelCells0:
; level table entry 0 ($05E5 & 7): counts in $0614, draws and marks cell types 1-8 from their tables, type-4 count $05E7, cell $0572, SpawnType5Slots9to13, SetStateMajor $30
    LDA #$23                    ; AD5B
    STA CellListCount           ; AD5D
    JSR DrawCellsType1          ; AD60
    JSR MarkCellsType1          ; AD63
    LDA #$03                    ; AD66
    STA CellListCount           ; AD68
    JSR DrawCellsType3          ; AD6B
    JSR MarkCellsType3          ; AD6E
    LDA #$06                    ; AD71
    STA CellListCount           ; AD73
    JSR DrawCellsType2          ; AD76
    JSR MarkCellsType2          ; AD79
    LDA #$0D                    ; AD7C
    STA CellListCount           ; AD7E
    JSR MarkCellsType4          ; AD81
    JSR DrawCellsType4          ; AD84
    LDA #$0A                    ; AD87
    STA CellListCount           ; AD89
    JSR MarkCellsType5          ; AD8C
    LDA #$05                    ; AD8F
    STA CellListCount           ; AD91
    JSR MarkCellsType6          ; AD94
    LDA #$03                    ; AD97
    STA CellListCount           ; AD99
    JSR MarkCellsType7          ; AD9C
    LDA #$01                    ; AD9F
    STA CellListCount           ; ADA1
    JSR MarkCellsType8          ; ADA4
    JSR DrawCellsType8          ; ADA7
    LDA #$0D                    ; ADAA
    STA BlockCount              ; ADAC
    LDA #$06                    ; ADAF
    STA Type5FirstEnd           ; ADB1
    LDA #$0A                    ; ADB4
    STA Type5End                ; ADB6
    LDA #$05                    ; ADB9
    STA Type6Count              ; ADBB
    LDA #$03                    ; ADBE
    STA Type7Count              ; ADC0
    LDA #$00                    ; ADC3
    STA CellLoopIndex           ; ADC5
    LDA #$06                    ; ADC8
    STA CellIndex               ; ADCA
    JSR DrawCellsType5          ; ADCD
    LDA #$06                    ; ADD0
    STA CellLoopIndex           ; ADD2
    LDA #$0A                    ; ADD5
    STA CellIndex               ; ADD7
    JSR DrawCellsType5          ; ADDA
    JSR DrawCellsType6          ; ADDD
    JSR DrawCellsType7          ; ADE0
    LDA #$60                    ; ADE3
    STA MowerCell               ; ADE5
    LDA #$98                    ; ADE8
    STA SpawnY                  ; ADEA
    LDA #$D8                    ; ADED
    STA SpawnX                  ; ADEF
    LDA #$00                    ; ADF2
    STA SpawnXHi                ; ADF4
    STA SpawnYHi                ; ADF7
    STA SpawnAction             ; ADFA
    JSR SpawnType5Slots9to13    ; ADFD
    LDA #$30                    ; AE00
    JSR SetStateMajor           ; AE02
    RTS                         ; AE05
SetUpLevelCells1:
; level table entry 1, as SetUpLevelCells0 with other counts
    LDA #$1B                    ; AE06
    STA CellListCount           ; AE08
    JSR DrawCellsType1          ; AE0B
    JSR MarkCellsType1          ; AE0E
    LDA #$06                    ; AE11
    STA CellListCount           ; AE13
    JSR DrawCellsType2          ; AE16
    JSR MarkCellsType2          ; AE19
    LDA #$15                    ; AE1C
    STA CellListCount           ; AE1E
    JSR MarkCellsType4          ; AE21
    JSR DrawCellsType4          ; AE24
    LDA #$0A                    ; AE27
    STA CellListCount           ; AE29
    JSR MarkCellsType5          ; AE2C
    LDA #$06                    ; AE2F
    STA CellListCount           ; AE31
    JSR MarkCellsType6          ; AE34
    LDA #$04                    ; AE37
    STA CellListCount           ; AE39
    JSR MarkCellsType7          ; AE3C
    LDA #$15                    ; AE3F
    STA BlockCount              ; AE41
    LDA #$06                    ; AE44
    STA Type5FirstEnd           ; AE46
    LDA #$0A                    ; AE49
    STA Type5End                ; AE4B
    LDA #$06                    ; AE4E
    STA Type6Count              ; AE50
    LDA #$04                    ; AE53
    STA Type7Count              ; AE55
    LDA #$00                    ; AE58
    STA CellLoopIndex           ; AE5A
    LDA #$06                    ; AE5D
    STA CellIndex               ; AE5F
    JSR DrawCellsType5          ; AE62
    LDA #$06                    ; AE65
    STA CellLoopIndex           ; AE67
    LDA #$0A                    ; AE6A
    STA CellIndex               ; AE6C
    JSR DrawCellsType5          ; AE6F
    JSR DrawCellsType6          ; AE72
    JSR DrawCellsType7          ; AE75
    LDA #$61                    ; AE78
    STA MowerCell               ; AE7A
    LDA #$98                    ; AE7D
    STA SpawnY                  ; AE7F
    LDA #$E8                    ; AE82
    STA SpawnX                  ; AE84
    LDA #$00                    ; AE87
    STA SpawnXHi                ; AE89
    STA SpawnYHi                ; AE8C
    STA SpawnAction             ; AE8F
    JSR SpawnType5Slots9to13    ; AE92
    LDA #$30                    ; AE95
    JSR SetStateMajor           ; AE97
    RTS                         ; AE9A
SetUpLevelCells2:
; level table entry 2
    LDA #$21                    ; AE9B
    STA CellListCount           ; AE9D
    JSR DrawCellsType1          ; AEA0
    JSR MarkCellsType1          ; AEA3
    LDA #$0A                    ; AEA6
    STA CellListCount           ; AEA8
    JSR DrawCellsType2          ; AEAB
    JSR MarkCellsType2          ; AEAE
    LDA #$04                    ; AEB1
    STA CellListCount           ; AEB3
    JSR DrawCellsType3          ; AEB6
    JSR MarkCellsType3          ; AEB9
    LDA #$0D                    ; AEBC
    STA CellListCount           ; AEBE
    JSR MarkCellsType4          ; AEC1
    JSR DrawCellsType4          ; AEC4
    LDA #$0A                    ; AEC7
    STA CellListCount           ; AEC9
    JSR MarkCellsType5          ; AECC
    LDA #$05                    ; AECF
    STA CellListCount           ; AED1
    JSR MarkCellsType6          ; AED4
    LDA #$03                    ; AED7
    STA CellListCount           ; AED9
    JSR MarkCellsType7          ; AEDC
    LDA #$04                    ; AEDF
    STA CellListCount           ; AEE1
    JSR MarkCellsType8          ; AEE4
    JSR DrawCellsType8          ; AEE7
    LDA #$0D                    ; AEEA
    STA BlockCount              ; AEEC
    LDA #$06                    ; AEEF
    STA Type5FirstEnd           ; AEF1
    LDA #$0A                    ; AEF4
    STA Type5End                ; AEF6
    LDA #$05                    ; AEF9
    STA Type6Count              ; AEFB
    LDA #$03                    ; AEFE
    STA Type7Count              ; AF00
    LDA #$00                    ; AF03
    STA CellLoopIndex           ; AF05
    LDA #$06                    ; AF08
    STA CellIndex               ; AF0A
    JSR DrawCellsType5          ; AF0D
    LDA #$06                    ; AF10
    STA CellLoopIndex           ; AF12
    LDA #$0A                    ; AF15
    STA CellIndex               ; AF17
    JSR DrawCellsType5          ; AF1A
    JSR DrawCellsType6          ; AF1D
    JSR DrawCellsType7          ; AF20
    LDA #$62                    ; AF23
    STA MowerCell               ; AF25
    LDA #$A8                    ; AF28
    STA SpawnY                  ; AF2A
    LDA #$18                    ; AF2D
    STA SpawnX                  ; AF2F
    LDA #$00                    ; AF32
    STA SpawnXHi                ; AF34
    STA SpawnYHi                ; AF37
    STA SpawnAction             ; AF3A
    JSR SpawnType5Slots9to13    ; AF3D
    LDA #$5D                    ; AF40
    STA Mower2Cell              ; AF42
    LDA #$98                    ; AF45
    STA SpawnY                  ; AF47
    LDA #$A8                    ; AF4A
    STA SpawnX                  ; AF4C
    LDA #$00                    ; AF4F
    STA SpawnXHi                ; AF51
    STA SpawnYHi                ; AF54
    STA SpawnAction             ; AF57
    JSR SpawnType12Slots9to13   ; AF5A
    LDA #$30                    ; AF5D
    JSR SetStateMajor           ; AF5F
    RTS                         ; AF62
SetUpLevelCells3:
; level table entry 3
    LDA #$07                    ; AF63
    STA CellListCount           ; AF65
    JSR DrawCellsType1          ; AF68
    JSR MarkCellsType1          ; AF6B
    LDA #$0B                    ; AF6E
    STA CellListCount           ; AF70
    JSR DrawCellsType2          ; AF73
    JSR MarkCellsType2          ; AF76
    LDA #$19                    ; AF79
    STA CellListCount           ; AF7B
    JSR DrawCellsType3          ; AF7E
    JSR MarkCellsType3          ; AF81
    LDA #$15                    ; AF84
    STA CellListCount           ; AF86
    JSR MarkCellsType4          ; AF89
    JSR DrawCellsType4          ; AF8C
    LDA #$0B                    ; AF8F
    STA CellListCount           ; AF91
    JSR MarkCellsType5          ; AF94
    LDA #$06                    ; AF97
    STA CellListCount           ; AF99
    JSR MarkCellsType6          ; AF9C
    LDA #$06                    ; AF9F
    STA CellListCount           ; AFA1
    JSR MarkCellsType7          ; AFA4
    LDA #$05                    ; AFA7
    STA CellListCount           ; AFA9
    JSR MarkCellsType8          ; AFAC
    JSR DrawCellsType8          ; AFAF
    LDA #$15                    ; AFB2
    STA BlockCount              ; AFB4
    LDA #$06                    ; AFB7
    STA Type5FirstEnd           ; AFB9
    LDA #$0B                    ; AFBC
    STA Type5End                ; AFBE
    LDA #$06                    ; AFC1
    STA Type6Count              ; AFC3
    LDA #$06                    ; AFC6
    STA Type7Count              ; AFC8
    LDA #$00                    ; AFCB
    STA CellLoopIndex           ; AFCD
    LDA #$06                    ; AFD0
    STA CellIndex               ; AFD2
    JSR DrawCellsType5          ; AFD5
    LDA #$06                    ; AFD8
    STA CellLoopIndex           ; AFDA
    LDA #$0B                    ; AFDD
    STA CellIndex               ; AFDF
    JSR DrawCellsType5          ; AFE2
    JSR DrawCellsType6          ; AFE5
    JSR DrawCellsType7          ; AFE8
    LDA #$53                    ; AFEB
    STA MowerCell               ; AFED
    LDA #$88                    ; AFF0
    STA SpawnY                  ; AFF2
    LDA #$E8                    ; AFF5
    STA SpawnX                  ; AFF7
    LDA #$00                    ; AFFA
    STA SpawnXHi                ; AFFC
    STA SpawnYHi                ; AFFF
    STA SpawnAction             ; B002
    JSR SpawnType5Slots9to13    ; B005
    LDA #$73                    ; B008
    STA Mower2Cell              ; B00A
    LDA #$B8                    ; B00D
    STA SpawnY                  ; B00F
    LDA #$48                    ; B012
    STA SpawnX                  ; B014
    LDA #$00                    ; B017
    STA SpawnXHi                ; B019
    STA SpawnYHi                ; B01C
    STA SpawnAction             ; B01F
    JSR SpawnType12Slots9to13   ; B022
    LDA #$48                    ; B025
    STA SpawnY                  ; B027
    LDA #$A8                    ; B02A
    STA SpawnX                  ; B02C
    LDA #$00                    ; B02F
    STA SpawnXHi                ; B031
    STA SpawnYHi                ; B034
    STA SpawnAction             ; B037
    JSR SpawnType14Slots2to8    ; B03A
    LDA #$30                    ; B03D
    JSR SetStateMajor           ; B03F
    RTS                         ; B042
SetUpLevelCells4:
; level table entry 4
    LDA #$10                    ; B043
    STA CellListCount           ; B045
    JSR DrawCellsType1          ; B048
    JSR MarkCellsType1          ; B04B
    LDA #$15                    ; B04E
    STA CellListCount           ; B050
    JSR DrawCellsType2          ; B053
    JSR MarkCellsType2          ; B056
    LDA #$0B                    ; B059
    STA CellListCount           ; B05B
    JSR DrawCellsType3          ; B05E
    JSR MarkCellsType3          ; B061
    LDA #$11                    ; B064
    STA CellListCount           ; B066
    JSR MarkCellsType4          ; B069
    JSR DrawCellsType4          ; B06C
    LDA #$0B                    ; B06F
    STA CellListCount           ; B071
    JSR MarkCellsType5          ; B074
    LDA #$06                    ; B077
    STA CellListCount           ; B079
    JSR MarkCellsType6          ; B07C
    LDA #$05                    ; B07F
    STA CellListCount           ; B081
    JSR MarkCellsType7          ; B084
    LDA #$03                    ; B087
    STA CellListCount           ; B089
    JSR MarkCellsType8          ; B08C
    JSR DrawCellsType8          ; B08F
    LDA #$15                    ; B092
    STA BlockCount              ; B094
    LDA #$06                    ; B097
    STA Type5FirstEnd           ; B099
    LDA #$0B                    ; B09C
    STA Type5End                ; B09E
    LDA #$06                    ; B0A1
    STA Type6Count              ; B0A3
    LDA #$05                    ; B0A6
    STA Type7Count              ; B0A8
    LDA #$00                    ; B0AB
    STA CellLoopIndex           ; B0AD
    LDA #$06                    ; B0B0
    STA CellIndex               ; B0B2
    JSR DrawCellsType5          ; B0B5
    LDA #$06                    ; B0B8
    STA CellLoopIndex           ; B0BA
    LDA #$0B                    ; B0BD
    STA CellIndex               ; B0BF
    JSR DrawCellsType5          ; B0C2
    JSR DrawCellsType6          ; B0C5
    JSR DrawCellsType7          ; B0C8
    LDA #$70                    ; B0CB
    STA MowerCell               ; B0CD
    LDA #$B8                    ; B0D0
    STA SpawnY                  ; B0D2
    LDA #$18                    ; B0D5
    STA SpawnX                  ; B0D7
    LDA #$00                    ; B0DA
    STA SpawnXHi                ; B0DC
    STA SpawnYHi                ; B0DF
    STA SpawnAction             ; B0E2
    JSR SpawnType5Slots9to13    ; B0E5
    LDA #$6C                    ; B0E8
    STA Mower2Cell              ; B0EA
    LDA #$A8                    ; B0ED
    STA SpawnY                  ; B0EF
    LDA #$B8                    ; B0F2
    STA SpawnX                  ; B0F4
    LDA #$00                    ; B0F7
    STA SpawnXHi                ; B0F9
    STA SpawnYHi                ; B0FC
    STA SpawnAction             ; B0FF
    JSR SpawnType12Slots9to13   ; B102
    LDA #$30                    ; B105
    JSR SetStateMajor           ; B107
    RTS                         ; B10A
B1ED_B10B:
    RTS                         ; B10B
StateMajor3:
    LDA LevelEndState           ; B10C
    CMP #$02                    ; B10F
    BEQ B1ED_B10B               ; B111
    JSR CountDownClock          ; B113
    INC CellAnimTimer           ; B116
    LDA CellAnimTimer           ; B119
    CMP #$10                    ; B11C
    BEQ B1ED_B198               ; B11E
    CMP #$20                    ; B120
    BEQ B1ED_B160               ; B122
    CMP #$30                    ; B124
    BEQ B1ED_B183               ; B126
    CMP #$40                    ; B128
    BEQ B1ED_B137               ; B12A
    LDA LivesLeft               ; B12C
    CMP #$00                    ; B12F
    BEQ B1ED_B10B               ; B131
    JSR HandlePause             ; B133
    RTS                         ; B136
B1ED_B137:
    LDA CellAnimPhase           ; B137
    CMP #$00                    ; B13A
    BEQ B1ED_B14F               ; B13C
    LDA #$00                    ; B13E
    STA CellAnimPhase           ; B140
    STA CellAnimTimer           ; B143
    JSR DrawType5CellsFirstGroup; B146
    LDA #$00                    ; B149
    STA CellAnimPhase           ; B14B
    RTS                         ; B14E
B1ED_B14F:
    LDA #$01                    ; B14F
    STA CellAnimPhase           ; B151
    STA CellAnimTimer           ; B154
    JSR DrawType5CellsFirstGroup; B157
    LDA #$01                    ; B15A
    STA CellAnimPhase           ; B15C
    RTS                         ; B15F
B1ED_B160:
    LDA CellAnimPhase           ; B160
    CMP #$00                    ; B163
    BEQ B1ED_B175               ; B165
    LDA #$00                    ; B167
    STA CellAnimPhase           ; B169
    JSR DrawType5CellsSecondGroup; B16C
    LDA #$01                    ; B16F
    STA CellAnimPhase           ; B171
    RTS                         ; B174
B1ED_B175:
    LDA #$01                    ; B175
    STA CellAnimPhase           ; B177
    JSR DrawType5CellsSecondGroup; B17A
    LDA #$00                    ; B17D
    STA CellAnimPhase           ; B17F
    RTS                         ; B182
B1ED_B183:
    LDA CellAnimPhase           ; B183
    CMP #$00                    ; B186
    BEQ B1ED_B19C               ; B188
    LDA #$00                    ; B18A
    STA CellAnimPhase           ; B18C
    JSR DrawCellsType6          ; B18F
    LDA #$01                    ; B192
    STA CellAnimPhase           ; B194
    RTS                         ; B197
B1ED_B198:
    JSR FlipType7Cells          ; B198
    RTS                         ; B19B
B1ED_B19C:
    LDA #$01                    ; B19C
    STA CellAnimPhase           ; B19E
    JSR DrawCellsType6          ; B1A1
    LDA #$00                    ; B1A4
    STA CellAnimPhase           ; B1A6
    RTS                         ; B1A9
; data region $3DB1AA-$3DB1AA (unused): bank 1ED $B1AA: opcode byte ($20) of JSR $B1D1, the first instruction of the routine $B1AA-$B1AD that nothing calls (JSR $B1D1, RTS), the rest of which is noted at $B1AB; never-run code that decodes cleanly to its end; no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 1E8-1EF gives $B1AA and no branch targets it (the 3 places in bank 1EF where the bytes $AA,$B1 occur in decoded code are a TAX and the opcode of the LDA (zp),Y after it); its only flag in the recordings is the discarded read after the RTS at $B1A9
    .byte $20
; data region $3DB1AB-$3DB1AD (unused): bank 1ED: routine $B1AA (JSR $B1D1 / RTS); its first byte is the line for $3DB1AA; no JSR/JMP or pointer to $B1AA in the module
    .byte $D1,$B1,$60
FlipType7Cells:
; DrawCellsType7 with the block choice $0587 flipped (StateMajor3, every 16 frames)
    LDA CellAnimPhase           ; B1AE
    CMP #$00                    ; B1B1
    BEQ B1ED_B1C3               ; B1B3
    LDA #$00                    ; B1B5
    STA CellAnimPhase           ; B1B7
    JSR DrawCellsType7          ; B1BA
    LDA #$01                    ; B1BD
    STA CellAnimPhase           ; B1BF
    RTS                         ; B1C2
B1ED_B1C3:
    LDA #$01                    ; B1C3
    STA CellAnimPhase           ; B1C5
    JSR DrawCellsType7          ; B1C8
    LDA #$00                    ; B1CB
    STA CellAnimPhase           ; B1CD
    RTS                         ; B1D0
; data region $3DB1D1-$3DB1D1 (unused): bank 1ED $B1D1: opcode byte ($AD) of LDA $0587, the first instruction of the never-run routine $B1D1-$B1F3 (flips the block choice $0587 around a JSR $D734, like FlipType7Cells), the rest of which is noted at $B1D2; its only caller is JSR $B1D1 at $B1AA, the routine that nothing calls: no JSR/JMP operand, pointer word or lo/hi immediate pair in banks 1E8-1EF gives $B1D1 anywhere else and no branch targets it (the pair at $B1AB is that JSR operand); its only flag in the recordings is the discarded read after the RTS at $B1D0
    .byte $AD
; data region $3DB1D2-$3DB1F3 (unused): bank 1ED: routine $B1D1, called only by the unused $B1AA: like FlipType7Cells $B1AE, flips the block choice $0587 around a JSR $D734 (instead of $B700); RTS at $B1F3
    .byte $87,$05,$C9,$00,$F0,$0E,$A9,$00,$8D,$87,$05,$20,$34,$D7,$A9,$01
    .byte $8D,$87,$05,$60,$A9,$01,$8D,$87,$05,$20,$34,$D7,$A9,$00,$8D,$87
    .byte $05,$60
StateMajor5:
    JSR ClearAllObjects         ; B1F4
    LDA #$10                    ; B1F7
    JSR SetStateMajor           ; B1F9
    RTS                         ; B1FC
SpawnPlayer:
; record at $0C02 (hit class 1), SpawnObjectSlots0to1
    LDA #$00                    ; B1FD
    STA SpawnAction             ; B1FF
    STA SpawnAnimSet            ; B202
    STA SpawnAngle              ; B205
    STA SpawnDamage             ; B208
    STA SpawnByte15             ; B20B
    STA SpawnFlags              ; B20E
    LDA #$01                    ; B211
    STA SpawnHitClass           ; B213
    LDA #$FF                    ; B216
    STA SpawnHealth             ; B218
    LDA #$0A                    ; B21B
    STA SpawnProBank            ; B21D
    LDA #$08                    ; B220
    STA SpawnFrameBank          ; B222
    LDA #$08                    ; B225
    STA SpawnSpriteAttr         ; B227
    LDA #$02                    ; B22A
    STA $04                     ; B22C
    LDA #$0C                    ; B22E
    STA $05                     ; B230
    JSR EmptyHook               ; B232
    JSR SpawnObjectSlots0to1    ; B235
    RTS                         ; B238
DrawCellsType1:
; for each position of the level's table ($CC73 by $05E5): the block at $0980 (QueueCellBlockAndWait)
    LDA Level                   ; B239
    ASL A                       ; B23C
    TAY                         ; B23D
    LDA LCC73,Y                 ; B23E
    STA $00                     ; B241
    LDA LCC73+1,Y               ; B243
    STA $01                     ; B246
    LDA CellLoopIndex           ; B248
    ASL A                       ; B24B
    TAY                         ; B24C
    LDA ($00),Y                 ; B24D
    SEC                         ; B24F
    SBC #$08                    ; B250
    STA CellPosY                ; B252
    INY                         ; B255
    LDA ($00),Y                 ; B256
    SEC                         ; B258
    SBC #$08                    ; B259
    STA CellPosX                ; B25B
    LDA #$09                    ; B25E
    STA $05                     ; B260
    LDA #$80                    ; B262
    STA $04                     ; B264
    JSR QueueCellBlockAndWait   ; B266
    INC CellLoopIndex           ; B269
    LDA CellLoopIndex           ; B26C
    CMP CellListCount           ; B26F
    BNE DrawCellsType1          ; B272
    RTS                         ; B274
MarkCellsType1:
; same positions: MarkCellAtPosition with type 1
    LDA #$00                    ; B275
    STA CellLoopIndex           ; B277
    LDA #$FF                    ; B27A
    STA CellIndex               ; B27C
B1ED_B27F:
    LDA #$01                    ; B27F
    STA MarkCellType            ; B281
    LDA Level                   ; B284
    ASL A                       ; B287
    TAY                         ; B288
    LDA LCC73,Y                 ; B289
    STA $00                     ; B28C
    LDA LCC73+1,Y               ; B28E
    STA $01                     ; B291
    LDA CellLoopIndex           ; B293
    ASL A                       ; B296
    TAY                         ; B297
    LDA ($00),Y                 ; B298
    STA CellPosY                ; B29A
    INY                         ; B29D
    LDA ($00),Y                 ; B29E
    STA CellPosX                ; B2A0
    JSR MarkCellAtPosition      ; B2A3
    LDA CellLoopIndex           ; B2A6
    CMP CellListCount           ; B2A9
    BNE B1ED_B27F               ; B2AC
    RTS                         ; B2AE
B1ED_B2AF:
; data region $3DB2AF-$3DB2AF (table): bank 1ED $B2AF: Y byte of cell 0 of the cell coordinate table $B2AF (Y, X per cell, cells 0-$7D), read by LDA $B2AF,Y at $A347, $A90D, $B459, $B9BA, $BE18, $D479 and $D6CC with Y = cell * 2 (each site tests the cell against $7E first); the search loops start at cell 0 (INC from $FF) and read $B2B0,Y first: the X byte $B2B0 of cell 0 is marked read by the recordings and is not a discarded-read address; LookupCellXY0572 ($D473/$D479) reads both bytes of the cell without a test between them; $B2AF itself is also the discarded read after the RTS at $B2AE, so its own flag is not the evidence
    .byte $28
B1ED_B2B0:
    .byte $18,$28,$28,$28,$38,$28,$48,$28,$58,$28,$68,$28,$78,$28,$88,$28
    .byte $98,$28,$A8,$28,$B8,$28,$C8,$28,$D8,$28,$E8,$38,$18,$38,$28,$38
    .byte $38,$38,$48,$38,$58,$38,$68,$38,$78,$38,$88,$38,$98,$38,$A8,$38
    .byte $B8,$38,$C8,$38,$D8,$38,$E8,$48,$18,$48,$28,$48,$38,$48,$48,$48
    .byte $58,$48,$68,$48,$78,$48,$88,$48,$98,$48,$A8,$48,$B8,$48,$C8,$48
    .byte $D8,$48,$E8,$58,$18,$58,$28,$58,$38,$58,$48,$58,$58,$58,$68,$58
    .byte $78,$58,$88,$58,$98,$58,$A8,$58,$B8,$58,$C8,$58,$D8,$58,$E8,$68
    .byte $18,$68,$28,$68,$38,$68,$48,$68,$58,$68,$68,$68,$78,$68,$88,$68
    .byte $98,$68,$A8,$68,$B8,$68,$C8,$68,$D8,$68,$E8,$78,$18,$78,$28,$78
    .byte $38,$78,$48,$78,$58,$78,$68,$78,$78,$78,$88,$78,$98,$78,$A8,$78
    .byte $B8,$78,$C8,$78,$D8,$78,$E8,$88,$18,$88,$28,$88,$38,$88,$48,$88
    .byte $58,$88,$68,$88,$78,$88,$88,$88,$98,$88,$A8,$88,$B8,$88,$C8,$88
    .byte $D8,$88,$E8,$98,$18,$98,$28,$98,$38,$98,$48,$98,$58,$98,$68,$98
    .byte $78,$98,$88,$98,$98,$98,$A8,$98,$B8,$98,$C8,$98,$D8,$98,$E8,$A8
    .byte $18,$A8,$28,$A8,$38,$A8,$48,$A8,$58,$A8,$68,$A8,$78,$A8,$88,$A8
    .byte $98,$A8,$A8,$A8,$B8,$A8,$C8,$A8,$D8,$A8,$E8
B1ED_B3AB:
    .byte $B8
B1ED_B3AC:
    .byte $18,$B8,$28,$B8,$38,$B8,$48,$B8,$58,$B8,$68,$B8,$78,$B8,$88,$B8
    .byte $98,$B8,$A8,$B8,$B8,$B8,$C8,$B8,$D8,$B8,$E8
DrawCellsType3:
; table $CD69: the block at $0900
    LDA #$00                    ; B3C7
    STA CellLoopIndex           ; B3C9
B1ED_B3CC:
    LDA Level                   ; B3CC
    ASL A                       ; B3CF
    TAY                         ; B3D0
    LDA LCD69,Y                 ; B3D1
    STA $00                     ; B3D4
    LDA LCD69+1,Y               ; B3D6
    STA $01                     ; B3D9
    LDA CellLoopIndex           ; B3DB
    ASL A                       ; B3DE
    TAY                         ; B3DF
    LDA ($00),Y                 ; B3E0
    SEC                         ; B3E2
    SBC #$08                    ; B3E3
    STA CellPosY                ; B3E5
    INY                         ; B3E8
    LDA ($00),Y                 ; B3E9
    SEC                         ; B3EB
    SBC #$08                    ; B3EC
    STA CellPosX                ; B3EE
    LDA #$09                    ; B3F1
    STA $05                     ; B3F3
    LDA #$00                    ; B3F5
    STA $04                     ; B3F7
    JSR QueueCellBlockAndWait   ; B3F9
    INC CellLoopIndex           ; B3FC
    LDA CellLoopIndex           ; B3FF
    CMP CellListCount           ; B402
    BNE B1ED_B3CC               ; B405
    RTS                         ; B407
MarkCellsType3:
; table $CD69: type 3
    LDA #$00                    ; B408
    STA CellLoopIndex           ; B40A
    LDA #$FF                    ; B40D
    STA CellIndex               ; B40F
B1ED_B412:
    LDA #$03                    ; B412
    STA MarkCellType            ; B414
    LDA Level                   ; B417
    ASL A                       ; B41A
    TAY                         ; B41B
    LDA LCD69,Y                 ; B41C
    STA $00                     ; B41F
    LDA LCD69+1,Y               ; B421
    STA $01                     ; B424
    LDA CellLoopIndex           ; B426
    ASL A                       ; B429
    TAY                         ; B42A
    LDA ($00),Y                 ; B42B
    STA CellPosY                ; B42D
    INY                         ; B430
    LDA ($00),Y                 ; B431
    STA CellPosX                ; B433
    JSR MarkCellAtPosition      ; B436
    LDA CellLoopIndex           ; B439
    CMP CellListCount           ; B43C
    BNE B1ED_B412               ; B43F
    RTS                         ; B441
MarkCellAtPosition:
; searches the cell coordinate tables from $057B+1 for X/Y $057C/$057D and stores type $0584 there (StoreCellType)
    INC CellIndex               ; B442
    LDA CellIndex               ; B445
    CMP #$7E                    ; B448
    BCS B1ED_B465               ; B44A
    LDA CellIndex               ; B44C
    ASL A                       ; B44F
    TAY                         ; B450
    LDA B1ED_B2B0,Y             ; B451
    CMP CellPosX                ; B454
    BNE MarkCellAtPosition      ; B457
    LDA B1ED_B2AF,Y             ; B459
    CMP CellPosY                ; B45C
    BNE MarkCellAtPosition      ; B45F
    JSR StoreCellType           ; B461
    RTS                         ; B464
B1ED_B465:
    LDA CellIndex               ; B465
    SEC                         ; B468
    SBC #$7E                    ; B469
    STA CellScanIndex           ; B46B
    LDA CellScanIndex           ; B46E
    ASL A                       ; B471
    TAY                         ; B472
    LDA B1ED_B3AC,Y             ; B473
    CMP CellPosX                ; B476
    BNE MarkCellAtPosition      ; B479
    LDA B1ED_B3AB,Y             ; B47B
    CMP CellPosY                ; B47E
    BNE MarkCellAtPosition      ; B481
    JSR StoreCellType           ; B483
    RTS                         ; B486
StoreCellType:
; $066D[$057B] = $0584; next position ($0579 + 1)
    LDY CellIndex               ; B487
    LDA MarkCellType            ; B48A
    STA CellTypes,Y             ; B48D
    LDA #$00                    ; B490
    STA CellIndex               ; B492
    INC CellLoopIndex           ; B495
    RTS                         ; B498
DrawCellsType2:
; table $CF91: the mowed block at $0908
    LDA #$00                    ; B499
    STA CellLoopIndex           ; B49B
B1ED_B49E:
    LDA Level                   ; B49E
    ASL A                       ; B4A1
    TAY                         ; B4A2
    LDA LCF91,Y                 ; B4A3
    STA $00                     ; B4A6
    LDA LCF91+1,Y               ; B4A8
    STA $01                     ; B4AB
    LDA CellLoopIndex           ; B4AD
    ASL A                       ; B4B0
    TAY                         ; B4B1
    LDA ($00),Y                 ; B4B2
    SEC                         ; B4B4
    SBC #$08                    ; B4B5
    STA CellPosY                ; B4B7
    INY                         ; B4BA
    LDA ($00),Y                 ; B4BB
    SEC                         ; B4BD
    SBC #$08                    ; B4BE
    STA CellPosX                ; B4C0
    LDA #$09                    ; B4C3
    STA $05                     ; B4C5
    LDA #$08                    ; B4C7
    STA $04                     ; B4C9
    JSR QueueCellBlockAndWait   ; B4CB
    INC CellLoopIndex           ; B4CE
    LDA CellLoopIndex           ; B4D1
    CMP CellListCount           ; B4D4
    BNE B1ED_B49E               ; B4D7
    RTS                         ; B4D9
MarkCellsType2:
; table $CF91: type 2 (mowed)
    LDA #$00                    ; B4DA
    STA CellLoopIndex           ; B4DC
    LDA #$FF                    ; B4DF
    STA CellIndex               ; B4E1
B1ED_B4E4:
    LDA #$02                    ; B4E4
    STA MarkCellType            ; B4E6
    LDA Level                   ; B4E9
    ASL A                       ; B4EC
    TAY                         ; B4ED
    LDA LCF91,Y                 ; B4EE
    STA $00                     ; B4F1
    LDA LCF91+1,Y               ; B4F3
    STA $01                     ; B4F6
    LDA CellLoopIndex           ; B4F8
    ASL A                       ; B4FB
    TAY                         ; B4FC
    LDA ($00),Y                 ; B4FD
    STA CellPosY                ; B4FF
    INY                         ; B502
    LDA ($00),Y                 ; B503
    STA CellPosX                ; B505
    JSR MarkCellAtPosition      ; B508
    LDA CellLoopIndex           ; B50B
    CMP CellListCount           ; B50E
    BNE B1ED_B4E4               ; B511
    RTS                         ; B513
DrawCellsType4:
; table $CDCF: the block at $098C
    LDA #$00                    ; B514
    STA CellLoopIndex           ; B516
B1ED_B519:
    LDA Level                   ; B519
    ASL A                       ; B51C
    TAY                         ; B51D
    LDA LCDCF,Y                 ; B51E
    STA $00                     ; B521
    LDA LCDCF+1,Y               ; B523
    STA $01                     ; B526
    LDA CellLoopIndex           ; B528
    ASL A                       ; B52B
    TAY                         ; B52C
    LDA ($00),Y                 ; B52D
    SEC                         ; B52F
    SBC #$08                    ; B530
    STA CellPosY                ; B532
    INY                         ; B535
    LDA ($00),Y                 ; B536
    SEC                         ; B538
    SBC #$08                    ; B539
    STA CellPosX                ; B53B
    LDA #$09                    ; B53E
    STA $05                     ; B540
    LDA #$8C                    ; B542
    STA $04                     ; B544
    JSR QueueCellBlockAndWait   ; B546
    INC CellLoopIndex           ; B549
    LDA CellLoopIndex           ; B54C
    CMP CellListCount           ; B54F
    BNE B1ED_B519               ; B552
    RTS                         ; B554
MarkCellsType4:
; table $CDCF: type 4, positions also kept in $05FE/$05E8
    LDA #$00                    ; B555
    STA CellLoopIndex           ; B557
    LDA #$FF                    ; B55A
    STA CellIndex               ; B55C
B1ED_B55F:
    LDA #$04                    ; B55F
    STA MarkCellType            ; B561
    LDA Level                   ; B564
    ASL A                       ; B567
    TAY                         ; B568
    LDA LCDCF,Y                 ; B569
    STA $00                     ; B56C
    LDA LCDCF+1,Y               ; B56E
    STA $01                     ; B571
    LDA CellLoopIndex           ; B573
    ASL A                       ; B576
    TAY                         ; B577
    LDA ($00),Y                 ; B578
    LDY CellLoopIndex           ; B57A
    STA BlockListY,Y            ; B57D
    STA CellPosY                ; B580
    LDA CellLoopIndex           ; B583
    ASL A                       ; B586
    TAY                         ; B587
    INY                         ; B588
    LDA ($00),Y                 ; B589
    LDY CellLoopIndex           ; B58B
    STA BlockListX,Y            ; B58E
    STA CellPosX                ; B591
    JSR MarkCellAtPosition      ; B594
    LDA CellLoopIndex           ; B597
    CMP CellListCount           ; B59A
    BNE B1ED_B55F               ; B59D
    RTS                         ; B59F
DrawType5CellsFirstGroup:
; DrawCellsType5 for entries 0 to $0617
    LDA #$00                    ; B5A0
    STA CellLoopIndex           ; B5A2
    LDA Type5FirstEnd           ; B5A5
    STA CellIndex               ; B5A8
    JSR DrawCellsType5          ; B5AB
    RTS                         ; B5AE
DrawType5CellsSecondGroup:
; DrawCellsType5 for entries $0617 to $0618
    LDA Type5FirstEnd           ; B5AF
    STA CellLoopIndex           ; B5B2
    LDA Type5End                ; B5B5
    STA CellIndex               ; B5B8
    JSR DrawCellsType5          ; B5BB
    RTS                         ; B5BE
B1ED_B5BF:
    INC CellLoopIndex           ; B5BF
    LDA CellLoopIndex           ; B5C2
    CMP CellIndex               ; B5C5
    BNE DrawCellsType5          ; B5C8
    RTS                         ; B5CA
DrawCellsType5:
; table $CE83: block $0984 or $0988 ($0587), skipped where CheckCellAtPosition sets $0589
    LDA Level                   ; B5CB
    ASL A                       ; B5CE
    TAY                         ; B5CF
    LDA LCE83,Y                 ; B5D0
    STA $00                     ; B5D3
    LDA LCE83+1,Y               ; B5D5
    STA $01                     ; B5D8
    LDA CellLoopIndex           ; B5DA
    ASL A                       ; B5DD
    TAY                         ; B5DE
    LDA ($00),Y                 ; B5DF
    STA CellPosY                ; B5E1
    INY                         ; B5E4
    LDA ($00),Y                 ; B5E5
    STA CellPosX                ; B5E7
    JSR CheckCellAtPosition     ; B5EA
    LDA CellCovered             ; B5ED
    CMP #$00                    ; B5F0
    BNE B1ED_B5BF               ; B5F2
    LDA #$09                    ; B5F4
    STA $05                     ; B5F6
    LDA #$84                    ; B5F8
    STA $04                     ; B5FA
    LDA CellAnimPhase           ; B5FC
    CMP #$01                    ; B5FF
    BEQ B1ED_B60B               ; B601
    LDA #$09                    ; B603
    STA $05                     ; B605
    LDA #$88                    ; B607
    STA $04                     ; B609
B1ED_B60B:
    JSR QueueCellBlock          ; B60B
    INC CellLoopIndex           ; B60E
    LDA CellLoopIndex           ; B611
    CMP CellIndex               ; B614
    BNE DrawCellsType5          ; B617
    RTS                         ; B619
MarkCellsType5:
; table $CE83: type 5
    LDA #$00                    ; B61A
    STA CellLoopIndex           ; B61C
    LDA #$FF                    ; B61F
    STA CellIndex               ; B621
B1ED_B624:
    LDA #$05                    ; B624
    STA MarkCellType            ; B626
    LDA Level                   ; B629
    ASL A                       ; B62C
    TAY                         ; B62D
    LDA LCE83,Y                 ; B62E
    STA $00                     ; B631
    LDA LCE83+1,Y               ; B633
    STA $01                     ; B636
    LDA CellLoopIndex           ; B638
    ASL A                       ; B63B
    TAY                         ; B63C
    LDA ($00),Y                 ; B63D
    STA CellPosY                ; B63F
    INY                         ; B642
    LDA ($00),Y                 ; B643
    STA CellPosX                ; B645
    JSR MarkCellAtPosition      ; B648
    LDA CellLoopIndex           ; B64B
    CMP CellListCount           ; B64E
    BNE B1ED_B624               ; B651
    RTS                         ; B653
B1ED_B654:
    INC CellLoopIndex           ; B654
    LDA CellLoopIndex           ; B657
    CMP CellIndex               ; B65A
    BNE B1ED_B66B               ; B65D
    RTS                         ; B65F
DrawCellsType6:
; table $CEF5: block $0A04 or $0A08
    LDA #$00                    ; B660
    STA CellLoopIndex           ; B662
    LDA Type6Count              ; B665
    STA CellIndex               ; B668
B1ED_B66B:
    LDA Level                   ; B66B
    ASL A                       ; B66E
    TAY                         ; B66F
    LDA LCEF5,Y                 ; B670
    STA $00                     ; B673
    LDA LCEF5+1,Y               ; B675
    STA $01                     ; B678
    LDA CellLoopIndex           ; B67A
    ASL A                       ; B67D
    TAY                         ; B67E
    LDA ($00),Y                 ; B67F
    STA CellPosY                ; B681
    INY                         ; B684
    LDA ($00),Y                 ; B685
    STA CellPosX                ; B687
    JSR CheckCellAtPosition     ; B68A
    LDA CellCovered             ; B68D
    CMP #$00                    ; B690
    BNE B1ED_B654               ; B692
    LDA #$0A                    ; B694
    STA $05                     ; B696
    LDA #$04                    ; B698
    STA $04                     ; B69A
    LDA CellAnimPhase           ; B69C
    CMP #$01                    ; B69F
    BEQ B1ED_B6AB               ; B6A1
    LDA #$0A                    ; B6A3
    STA $05                     ; B6A5
    LDA #$08                    ; B6A7
    STA $04                     ; B6A9
B1ED_B6AB:
    JSR QueueCellBlock          ; B6AB
    INC CellLoopIndex           ; B6AE
    LDA CellLoopIndex           ; B6B1
    CMP CellIndex               ; B6B4
    BNE B1ED_B66B               ; B6B7
    RTS                         ; B6B9
MarkCellsType6:
; table $CEF5: type 6
    LDA #$00                    ; B6BA
    STA CellLoopIndex           ; B6BC
    LDA #$FF                    ; B6BF
    STA CellIndex               ; B6C1
B1ED_B6C4:
    LDA #$06                    ; B6C4
    STA MarkCellType            ; B6C6
    LDA Level                   ; B6C9
    ASL A                       ; B6CC
    TAY                         ; B6CD
    LDA LCEF5,Y                 ; B6CE
    STA $00                     ; B6D1
    LDA LCEF5+1,Y               ; B6D3
    STA $01                     ; B6D6
    LDA CellLoopIndex           ; B6D8
    ASL A                       ; B6DB
    TAY                         ; B6DC
    LDA ($00),Y                 ; B6DD
    STA CellPosY                ; B6DF
    INY                         ; B6E2
    LDA ($00),Y                 ; B6E3
    STA CellPosX                ; B6E5
    JSR MarkCellAtPosition      ; B6E8
    LDA CellLoopIndex           ; B6EB
    CMP CellListCount           ; B6EE
    BNE B1ED_B6C4               ; B6F1
    RTS                         ; B6F3
B1ED_B6F4:
    INC CellLoopIndex           ; B6F4
    LDA CellLoopIndex           ; B6F7
    CMP CellIndex               ; B6FA
    BNE B1ED_B70B               ; B6FD
    RTS                         ; B6FF
DrawCellsType7:
; table $CF37: block $0A84 or $0A88
    LDA #$00                    ; B700
    STA CellLoopIndex           ; B702
    LDA Type7Count              ; B705
    STA CellIndex               ; B708
B1ED_B70B:
    LDA Level                   ; B70B
    ASL A                       ; B70E
    TAY                         ; B70F
    LDA LCF37,Y                 ; B710
    STA $00                     ; B713
    LDA LCF37+1,Y               ; B715
    STA $01                     ; B718
    LDA CellLoopIndex           ; B71A
    ASL A                       ; B71D
    TAY                         ; B71E
    LDA ($00),Y                 ; B71F
    STA CellPosY                ; B721
    INY                         ; B724
    LDA ($00),Y                 ; B725
    STA CellPosX                ; B727
    JSR CheckCellAtPosition     ; B72A
    LDA CellCovered             ; B72D
    CMP #$00                    ; B730
    BNE B1ED_B6F4               ; B732
    LDA #$0A                    ; B734
    STA $05                     ; B736
    LDA #$84                    ; B738
    STA $04                     ; B73A
    LDA CellAnimPhase           ; B73C
    CMP #$01                    ; B73F
    BEQ B1ED_B74B               ; B741
    LDA #$0A                    ; B743
    STA $05                     ; B745
    LDA #$88                    ; B747
    STA $04                     ; B749
B1ED_B74B:
    JSR QueueCellBlock          ; B74B
    INC CellLoopIndex           ; B74E
    LDA CellLoopIndex           ; B751
    CMP CellIndex               ; B754
    BNE B1ED_B70B               ; B757
    RTS                         ; B759
MarkCellsType7:
; table $CF37: type 7
    LDA #$00                    ; B75A
    STA CellLoopIndex           ; B75C
    LDA #$FF                    ; B75F
    STA CellIndex               ; B761
B1ED_B764:
    LDA #$07                    ; B764
    STA MarkCellType            ; B766
    LDA Level                   ; B769
    ASL A                       ; B76C
    TAY                         ; B76D
    LDA LCF37,Y                 ; B76E
    STA $00                     ; B771
    LDA LCF37+1,Y               ; B773
    STA $01                     ; B776
    LDA CellLoopIndex           ; B778
    ASL A                       ; B77B
    TAY                         ; B77C
    LDA ($00),Y                 ; B77D
    STA CellPosY                ; B77F
    INY                         ; B782
    LDA ($00),Y                 ; B783
    STA CellPosX                ; B785
    JSR MarkCellAtPosition      ; B788
    LDA CellLoopIndex           ; B78B
    CMP CellListCount           ; B78E
    BNE B1ED_B764               ; B791
    RTS                         ; B793
QueueCellBlockAndWait:
; 2x2 block from screen offset ($04) at pixel ($057D,$057C) through QueueScreenBlockX2, then one WaitNMI
    LDA CellPosY                ; B794
    LSR A                       ; B797
    LSR A                       ; B798
    LSR A                       ; B799
    LSR A                       ; B79A
    LSR A                       ; B79B
    STA $03                     ; B79C
    LDA CellPosY                ; B79E
    LSR A                       ; B7A1
    AND #$0F                    ; B7A2
    ASL A                       ; B7A4
    ASL A                       ; B7A5
    ASL A                       ; B7A6
    ASL A                       ; B7A7
    STA CellPosY                ; B7A8
    LDA CellPosX                ; B7AB
    LSR A                       ; B7AE
    LSR A                       ; B7AF
    STA CellPosX                ; B7B0
    LDA CellPosX                ; B7B3
    CLC                         ; B7B6
    ADC CellPosY                ; B7B7
    STA $02                     ; B7BA
    LDA #$02                    ; B7BC
    STA $06                     ; B7BE
    LDA #$02                    ; B7C0
    STA $07                     ; B7C2
    JSR QueueScreenBlockX2      ; B7C4
    LDA NMIFlag                 ; B7C7
    AND #$7F                    ; B7C9
    STA NMIFlag                 ; B7CB
    JSR WaitNMI                 ; B7CD
    RTS                         ; B7D0
QueueCellBlock:
; as QueueCellBlockAndWait without the wait
    LDA CellPosY                ; B7D1
    LSR A                       ; B7D4
    LSR A                       ; B7D5
    LSR A                       ; B7D6
    LSR A                       ; B7D7
    LSR A                       ; B7D8
    STA $03                     ; B7D9
    LDA CellPosY                ; B7DB
    LSR A                       ; B7DE
    AND #$0F                    ; B7DF
    ASL A                       ; B7E1
    ASL A                       ; B7E2
    ASL A                       ; B7E3
    ASL A                       ; B7E4
    STA CellPosY                ; B7E5
    LDA CellPosX                ; B7E8
    LSR A                       ; B7EB
    LSR A                       ; B7EC
    STA CellPosX                ; B7ED
    LDA CellPosX                ; B7F0
    CLC                         ; B7F3
    ADC CellPosY                ; B7F4
    STA $02                     ; B7F7
    LDA #$02                    ; B7F9
    STA $06                     ; B7FB
    LDA #$02                    ; B7FD
    STA $07                     ; B7FF
    JSR QueueScreenBlockX2      ; B801
    RTS                         ; B804
SpawnType14Slots2to8:
; type $0E, hit class 7 (SpawnFromRecordSlots2to8)
    LDA #$0E                    ; B805
    STA SpawnType               ; B807
    LDA #$07                    ; B80A
    STA SpawnHitClass           ; B80C
    JSR SpawnFromRecordSlots2to8; B80F
    RTS                         ; B812
SpawnType13Slots2to8:
; type $0D, hit class 2
    LDA #$0D                    ; B813
    STA SpawnType               ; B815
    LDA #$02                    ; B818
    STA SpawnHitClass           ; B81A
    JSR SpawnFromRecordSlots2to8; B81D
    RTS                         ; B820
SpawnType1Slots2to8:
; type 1, hit class 2
    LDA #$01                    ; B821
    STA SpawnType               ; B823
    LDA #$02                    ; B826
    STA SpawnHitClass           ; B828
    JSR SpawnFromRecordSlots2to8; B82B
    RTS                         ; B82E
SpawnType15Slots2to8:
; type $0F, hit class 8
    LDA #$0F                    ; B82F
    STA SpawnType               ; B831
    LDA #$08                    ; B834
    STA SpawnHitClass           ; B836
    JSR SpawnFromRecordSlots2to8; B839
    RTS                         ; B83C
SpawnType3Slots2to8:
; type 3, hit class 0, $0C03 = 0 (SpawnFromRecordSlots2to8); called by StartLevel0-3
    LDA #$03                    ; B83D
    STA SpawnType               ; B83F
    LDA #$00                    ; B842
    STA SpawnHitClass           ; B844
    LDA #$00                    ; B847
    STA SpawnAction             ; B849
    JSR SpawnFromRecordSlots2to8; B84C
    RTS                         ; B84F
SpawnType5Slots9to13:
; type 5, hit class 4 (SpawnFromRecordSlots9to13)
    LDA #$05                    ; B850
    STA SpawnType               ; B852
    LDA #$04                    ; B855
    STA SpawnHitClass           ; B857
    LDA #$00                    ; B85A
    STA SpawnAction             ; B85C
    JSR SpawnFromRecordSlots9to13; B85F
    RTS                         ; B862
SpawnType12Slots9to13:
; type $0C, hit class 6
    LDA #$0C                    ; B863
    STA SpawnType               ; B865
    LDA #$06                    ; B868
    STA SpawnHitClass           ; B86A
    LDA #$00                    ; B86D
    STA SpawnAction             ; B86F
    JSR SpawnFromRecordSlots9to13; B872
    RTS                         ; B875
SpawnType8Slots9to13:
; type 8, hit class 0 at X $84, Y $78 (SpawnFromRecordSlots9to13); the pause object of SpawnPauseObject
    LDA #$08                    ; B876
    STA SpawnType               ; B878
    LDA #$00                    ; B87B
    STA SpawnHitClass           ; B87D
    LDA #$00                    ; B880
    STA SpawnAction             ; B882
    LDA #$78                    ; B885
    STA SpawnY                  ; B887
    LDA #$84                    ; B88A
    STA SpawnX                  ; B88C
    LDA #$00                    ; B88F
    STA SpawnXHi                ; B891
    STA SpawnYHi                ; B894
    JSR SpawnFromRecordSlots9to13; B897
    RTS                         ; B89A
SpawnType2AheadOfObject:
; type 2, hit class 3, 16 px ahead of object X in direction $0585 (table $A4AC); position also in $05C2/$05C3
    LDA PlayerFacing            ; B89B
    ASL A                       ; B89E
    TAY                         ; B89F
    LDA B1ED_A4AD,Y             ; B8A0
    STA PushedBlockX            ; B8A3
    LDA B1ED_A4AC,Y             ; B8A6
    STA PushedBlockY            ; B8A9
    LDA EVTXPosiL,X             ; B8AC
    SEC                         ; B8AF
    SBC PushedBlockX            ; B8B0
    STA SpawnX                  ; B8B3
    STA SpawnedBlockX           ; B8B6
    LDA EVTYPosiL,X             ; B8B9
    SEC                         ; B8BC
    SBC PushedBlockY            ; B8BD
    STA SpawnY                  ; B8C0
    STA SpawnedBlockY           ; B8C3
    LDA #$00                    ; B8C6
    STA SpawnXHi                ; B8C8
    STA SpawnYHi                ; B8CB
    LDA #$00                    ; B8CE
    STA SpawnAction             ; B8D0
    LDA #$02                    ; B8D3
    STA SpawnType               ; B8D5
    LDA #$03                    ; B8D8
    STA SpawnHitClass           ; B8DA
    JSR SpawnFromRecordSlots2to8; B8DD
    RTS                         ; B8E0
SpawnType6Slots2to8:
; type 6, hit class 4 (SpawnFromRecordSlots2to8); called by MowCellBelow and the other MowCell routines
; data region $3DB8E1-$3DB8EE (code): code that decoded code at $D2CC (bank 1ED) branches, falls or calls into; not decoded by disasm.py; bank 1ED is the only bank of the module placed at $A000-$BFFF
    LDA #$06                    ; B8E1
    STA SpawnType               ; B8E3
    LDA #$04                    ; B8E6
    STA SpawnHitClass           ; B8E8
    JSR SpawnFromRecordSlots2to8; B8EB
    RTS                         ; B8EE
SpawnType7Slots2to8:
; type 7, hit class 5
    LDA #$07                    ; B8EF
    STA SpawnType               ; B8F1
    LDA #$05                    ; B8F4
    STA SpawnHitClass           ; B8F6
    LDA #$00                    ; B8F9
    STA SpawnAction             ; B8FB
    JSR SpawnFromRecordSlots2to8; B8FE
    RTS                         ; B901
SpawnType10Slots2to8:
; type $0A, hit class 0
    LDA #$0A                    ; B902
    STA SpawnType               ; B904
    LDA #$00                    ; B907
    STA SpawnHitClass           ; B909
    LDA #$00                    ; B90C
    STA SpawnAction             ; B90E
    JSR SpawnFromRecordSlots2to8; B911
    RTS                         ; B914
SpawnType9:
; type 9, hit class 0, slots 2-8; called on the game-over path
    LDA #$09                    ; B915
    STA SpawnType               ; B917
    LDA #$00                    ; B91A
    STA SpawnHitClass           ; B91C
    LDA #$00                    ; B91F
    STA SpawnAction             ; B921
    JSR SpawnFromRecordSlots2to8; B924
    RTS                         ; B927
SpawnType11Slots2to8:
; type $0B, hit class 4
    LDA #$0B                    ; B928
    STA SpawnType               ; B92A
    LDA #$04                    ; B92D
    STA SpawnHitClass           ; B92F
    JSR SpawnFromRecordSlots2to8; B932
    RTS                         ; B935
SpawnFromRecordSlots2to8:
; fills the rest of the record at $0C02, SpawnObjectSlots2to8
    LDA #$00                    ; B936
    STA SpawnAnimSet            ; B938
    STA SpawnAngle              ; B93B
    STA SpawnFlags              ; B93E
    STA SpawnDamage             ; B941
    STA SpawnByte15             ; B944
    LDA #$FF                    ; B947
    STA SpawnHealth             ; B949
    LDA #$0A                    ; B94C
    STA SpawnProBank            ; B94E
    LDA #$08                    ; B951
    STA SpawnFrameBank          ; B953
    LDA #$08                    ; B956
    STA SpawnSpriteAttr         ; B958
    LDA #$02                    ; B95B
    STA $04                     ; B95D
    LDA #$0C                    ; B95F
    STA $05                     ; B961
    JSR EmptyHook               ; B963
    JSR SpawnObjectSlots2to8    ; B966
    RTS                         ; B969
SpawnFromRecordSlots9to13:
; the same, SpawnObjectSlots9to13
    LDA #$00                    ; B96A
    STA SpawnAnimSet            ; B96C
    STA SpawnAngle              ; B96F
    STA SpawnFlags              ; B972
    STA SpawnDamage             ; B975
    STA SpawnByte15             ; B978
    LDA #$FF                    ; B97B
    STA SpawnHealth             ; B97D
    LDA #$0A                    ; B980
    STA SpawnProBank            ; B982
    LDA #$08                    ; B985
    STA SpawnFrameBank          ; B987
    LDA #$08                    ; B98A
    STA SpawnSpriteAttr         ; B98C
    LDA #$02                    ; B98F
    STA $04                     ; B991
    LDA #$0C                    ; B993
    STA $05                     ; B995
    JSR EmptyHook               ; B997
    JSR SpawnObjectSlots9to13   ; B99A
    RTS                         ; B99D
CheckCellAtPosition:
; finds the cell at X/Y $057C/$057D ($0583), then CheckCellCovered
    LDA #$FF                    ; B99E
    STA CellScanIndex           ; B9A0
B1ED_B9A3:
    INC CellScanIndex           ; B9A3
    LDA CellScanIndex           ; B9A6
    CMP #$7E                    ; B9A9
    BCS B1ED_B9C6               ; B9AB
    LDA CellScanIndex           ; B9AD
    ASL A                       ; B9B0
    TAY                         ; B9B1
    LDA B1ED_B2B0,Y             ; B9B2
    CMP CellPosX                ; B9B5
    BNE B1ED_B9A3               ; B9B8
    LDA B1ED_B2AF,Y             ; B9BA
    CMP CellPosY                ; B9BD
    BNE B1ED_B9A3               ; B9C0
    JSR CheckCellCovered        ; B9C2
    RTS                         ; B9C5
B1ED_B9C6:
    LDA CellScanIndex           ; B9C6
    SEC                         ; B9C9
    SBC #$7E                    ; B9CA
    STA CellScanIndex2          ; B9CC
    LDA CellScanIndex2          ; B9CF
    ASL A                       ; B9D2
    TAY                         ; B9D3
    LDA B1ED_B3AC,Y             ; B9D4
    CMP CellPosX                ; B9D7
    BNE B1ED_B9A3               ; B9DA
    LDA B1ED_B3AB,Y             ; B9DC
    CMP CellPosY                ; B9DF
    BNE B1ED_B9A3               ; B9E2
    JSR CheckCellCovered        ; B9E4
    RTS                         ; B9E7
CheckCellCovered:
; $0589 = 1 if the cell's type is 0, 2, 4 or 8, else 0 and the position moves back 8 px
    LDY CellScanIndex           ; B9E8
    LDA CellTypes,Y             ; B9EB
    CMP #$02                    ; B9EE
    BEQ B1ED_BA1C               ; B9F0
    LDY CellScanIndex           ; B9F2
    LDA CellTypes,Y             ; B9F5
    CMP #$04                    ; B9F8
    BEQ B1ED_BA1C               ; B9FA
    CMP #$00                    ; B9FC
    BEQ B1ED_BA1C               ; B9FE
    CMP #$08                    ; BA00
    BEQ B1ED_BA1C               ; BA02
    LDA #$00                    ; BA04
    STA CellCovered             ; BA06
    LDA CellPosX                ; BA09
    SEC                         ; BA0C
    SBC #$08                    ; BA0D
    STA CellPosX                ; BA0F
    LDA CellPosY                ; BA12
    SEC                         ; BA15
    SBC #$08                    ; BA16
    STA CellPosY                ; BA18
    RTS                         ; BA1B
B1ED_BA1C:
    LDA #$01                    ; BA1C
    STA CellCovered             ; BA1E
    RTS                         ; BA21
MarkCellsType8:
; table $CF6B: type 8
    LDA #$00                    ; BA22
    STA CellLoopIndex           ; BA24
    LDA #$FF                    ; BA27
    STA CellIndex               ; BA29
B1ED_BA2C:
    LDA #$08                    ; BA2C
    STA MarkCellType            ; BA2E
    LDA Level                   ; BA31
    ASL A                       ; BA34
    TAY                         ; BA35
    LDA LCF6B,Y                 ; BA36
    STA $00                     ; BA39
    LDA LCF6B+1,Y               ; BA3B
    STA $01                     ; BA3E
    LDA CellLoopIndex           ; BA40
    ASL A                       ; BA43
    TAY                         ; BA44
    LDA ($00),Y                 ; BA45
    STA CellPosY                ; BA47
    INY                         ; BA4A
    LDA ($00),Y                 ; BA4B
    STA CellPosX                ; BA4D
    JSR MarkCellAtPosition      ; BA50
    LDA CellLoopIndex           ; BA53
    CMP CellListCount           ; BA56
    BNE B1ED_BA2C               ; BA59
    RTS                         ; BA5B
DrawCellsType8:
; table $CF6B: the block at $0904
    LDA #$00                    ; BA5C
    STA CellLoopIndex           ; BA5E
B1ED_BA61:
    LDA Level                   ; BA61
    ASL A                       ; BA64
    TAY                         ; BA65
    LDA LCF6B,Y                 ; BA66
    STA $00                     ; BA69
    LDA LCF6B+1,Y               ; BA6B
    STA $01                     ; BA6E
    LDA CellLoopIndex           ; BA70
    ASL A                       ; BA73
    TAY                         ; BA74
    LDA ($00),Y                 ; BA75
    SEC                         ; BA77
    SBC #$08                    ; BA78
    STA CellPosY                ; BA7A
    INY                         ; BA7D
    LDA ($00),Y                 ; BA7E
    SEC                         ; BA80
    SBC #$08                    ; BA81
    STA CellPosX                ; BA83
    LDA #$09                    ; BA86
    STA $05                     ; BA88
    LDA #$04                    ; BA8A
    STA $04                     ; BA8C
    JSR QueueCellBlockAndWait   ; BA8E
    INC CellLoopIndex           ; BA91
    LDA CellLoopIndex           ; BA94
    CMP CellListCount           ; BA97
    BNE B1ED_BA61               ; BA9A
    RTS                         ; BA9C
CountDownClock:
; every $2C frames: $05DD + 1 (up to $1E), seconds digit $05D1 - 1 drawn at PPU $06A2; at 9 CountDownClockTens; at 0 it goes back to 10, and with $05D2 and $05D3 at 0 the time is up: ClearAllObjects, $05DC = 2, SpawnType9
    INC ClockFrameCounter       ; BA9D
    LDA ClockFrameCounter       ; BAA0
    CMP #$2C                    ; BAA3
    BCC B1ED_BB0B               ; BAA5
    LDA SecondsPlayed           ; BAA7
    CMP #$1E                    ; BAAA
    BCS B1ED_BAB1               ; BAAC
    INC SecondsPlayed           ; BAAE
B1ED_BAB1:
    LDA #$00                    ; BAB1
    STA ClockFrameCounter       ; BAB3
    DEC ClockDigits             ; BAB6
    LDA ClockDigits             ; BAB9
    ASL A                       ; BABC
    TAY                         ; BABD
    LDA B1ED_BB0D,Y             ; BABE
    STA $05                     ; BAC1
    LDA B1ED_BB0C,Y             ; BAC3
    STA $04                     ; BAC6
    LDA #$06                    ; BAC8
    STA $03                     ; BACA
    LDA #$A2                    ; BACC
    STA $02                     ; BACE
    LDA #$01                    ; BAD0
    STA $06                     ; BAD2
    LDA #$02                    ; BAD4
    STA $07                     ; BAD6
    JSR QueueScreenBlockX2      ; BAD8
    LDA ClockDigits             ; BADB
    CMP #$00                    ; BADE
    BEQ B1ED_BAED               ; BAE0
    LDA ClockDigits             ; BAE2
    CMP #$09                    ; BAE5
    BNE B1ED_BB0B               ; BAE7
    JSR CountDownClockTens      ; BAE9
    RTS                         ; BAEC
B1ED_BAED:
    LDA #$0A                    ; BAED
    STA ClockDigits             ; BAEF
    LDA ClockDigits+1           ; BAF2
    CMP #$00                    ; BAF5
    BNE B1ED_BB0B               ; BAF7
    LDA ClockDigits+2           ; BAF9
    CMP #$00                    ; BAFC
    BNE B1ED_BB0B               ; BAFE
    JSR ClearAllObjects         ; BB00
    LDA #$02                    ; BB03
    STA LevelEndState           ; BB05
    JSR SpawnType9              ; BB08
B1ED_BB0B:
    RTS                         ; BB0B
B1ED_BB0C:
; data region $3DBB0C-$3DBB0C (table): bank 1ED $BB0C: low byte of entry 0 of the 11-word clock digit block table $BB0C, read by LDA $BB0C,Y at $BAC3 (to $04) with Y = ClockDigits * 2 after the DEC at $BAB6, right after LDA $BB0D,Y at $BABE with the same Y; $BB0D of entry 0 is marked read by the recordings and is not a discarded-read address, so Y = 0 (the digit reaching 0) occurred there; $BB0C itself is also the discarded read after the RTS at $BB0B, so its own flag is not the evidence
    .byte $92
B1ED_BB0D:
    .byte $08,$80,$08,$82,$08,$84,$08,$86,$08,$88,$08,$8A,$08,$8C,$08,$8E
    .byte $08,$90,$08,$92,$08
CountDownClockTens:
; $05D2 - 1 drawn at PPU $06A0; at 5 CountDownClockMinutes; at 0, with minutes left, back to 6
    DEC ClockDigits+1           ; BB22
    LDA ClockDigits+1           ; BB25
    ASL A                       ; BB28
    TAY                         ; BB29
    LDA B1ED_BB0D,Y             ; BB2A
    STA $05                     ; BB2D
    LDA B1ED_BB0C,Y             ; BB2F
    STA $04                     ; BB32
    LDA #$06                    ; BB34
    STA $03                     ; BB36
    LDA #$A0                    ; BB38
    STA $02                     ; BB3A
    LDA #$01                    ; BB3C
    STA $06                     ; BB3E
    LDA #$02                    ; BB40
    STA $07                     ; BB42
    JSR QueueScreenBlockX2      ; BB44
    LDA ClockDigits+1           ; BB47
    CMP #$00                    ; BB4A
    BEQ B1ED_BB59               ; BB4C
    LDA ClockDigits+1           ; BB4E
    CMP #$05                    ; BB51
    BNE B1ED_BB66               ; BB53
    JSR CountDownClockMinutes   ; BB55
    RTS                         ; BB58
B1ED_BB59:
    LDA ClockDigits+2           ; BB59
    CMP #$00                    ; BB5C
    BEQ B1ED_BB66               ; BB5E
    LDA #$06                    ; BB60
    STA ClockDigits+1           ; BB62
    RTS                         ; BB65
B1ED_BB66:
    RTS                         ; BB66
CountDownClockMinutes:
; $05D3 - 1 drawn at PPU $069C
    DEC ClockDigits+2           ; BB67
    LDA ClockDigits+2           ; BB6A
    ASL A                       ; BB6D
    TAY                         ; BB6E
    LDA B1ED_BB0D,Y             ; BB6F
    STA $05                     ; BB72
    LDA B1ED_BB0C,Y             ; BB74
    STA $04                     ; BB77
    LDA #$06                    ; BB79
    STA $03                     ; BB7B
    LDA #$9C                    ; BB7D
    STA $02                     ; BB7F
    LDA #$01                    ; BB81
    STA $06                     ; BB83
    LDA #$02                    ; BB85
    STA $07                     ; BB87
    JSR QueueScreenBlockX2      ; BB89
    LDA ClockDigits+2           ; BB8C
    CMP #$00                    ; BB8F
    BEQ B1ED_BB94               ; BB91
    RTS                         ; BB93
B1ED_BB94:
    RTS                         ; BB94
DecrementGemsLeft:
; units digit $05D4 - 1 drawn at PPU $06BA; at 9 DecrementGemsLeftTens, at 0 it becomes $0A
    DEC GemsLeftDigits          ; BB95
    LDA GemsLeftDigits          ; BB98
    ASL A                       ; BB9B
    TAY                         ; BB9C
    LDA B1ED_BBD4,Y             ; BB9D
    STA $05                     ; BBA0
    LDA B1ED_BBD3,Y             ; BBA2
    STA $04                     ; BBA5
    LDA #$06                    ; BBA7
    STA $03                     ; BBA9
    LDA #$BA                    ; BBAB
    STA $02                     ; BBAD
    LDA #$01                    ; BBAF
    STA $06                     ; BBB1
    LDA #$01                    ; BBB3
    STA $07                     ; BBB5
    JSR QueueScreenBlockX2      ; BBB7
    LDA GemsLeftDigits          ; BBBA
    CMP #$00                    ; BBBD
    BEQ B1ED_BBCC               ; BBBF
    LDA GemsLeftDigits          ; BBC1
    CMP #$09                    ; BBC4
    BNE B1ED_BBD2               ; BBC6
    JSR DecrementGemsLeftTens   ; BBC8
    RTS                         ; BBCB
B1ED_BBCC:
    LDA #$0A                    ; BBCC
    STA GemsLeftDigits          ; BBCE
    RTS                         ; BBD1
B1ED_BBD2:
    RTS                         ; BBD2
B1ED_BBD3:
; data region $3DBBD3-$3DBBD3 (table): bank 1ED $BBD3: low byte of entry 0 of the 11-word gems-left digit block table $BBD3, read by LDA $BBD3,Y at $BBA2 (to $04) in DecrementGemsLeft with Y = GemsLeftDigits * 2 after the DEC at $BB95, right after LDA $BBD4,Y at $BB9D with the same Y; $BBD4 of entry 0 is marked read by the recordings and is not a discarded-read address, so Y = 0 (the digit reaching 0) occurred there; $BBD3 itself is also the discarded read after the RTS at $BBD2, so its own flag is not the evidence
    .byte $12
B1ED_BBD4:
    .byte $08,$00,$08,$02,$08,$04,$08,$06,$08,$08,$08,$0A,$08,$0C,$08,$0E
    .byte $08,$10,$08
; data region $3DBBE7-$3DBBE8 (unused): bank 1ED: entry 10 ($0812, the same as entry 0) of the digit tile table at $BBD3 (low bytes) / $BBD4 (high); DecrementGemsLeft $BB95 and DecrementGemsLeftTens $BBE9 read it with the digit * 2 after a DEC, and only set the digit to $0A when it is 0, so they read entries 0-9
    .byte $12,$08
DecrementGemsLeftTens:
; $05D5 - 1 drawn at PPU $06B8; at 0 it becomes $0A
    DEC GemsLeftDigits+1        ; BBE9
    LDA GemsLeftDigits+1        ; BBEC
    ASL A                       ; BBEF
    TAY                         ; BBF0
    LDA B1ED_BBD4,Y             ; BBF1
    STA $05                     ; BBF4
    LDA B1ED_BBD3,Y             ; BBF6
    STA $04                     ; BBF9
    LDA #$06                    ; BBFB
    STA $03                     ; BBFD
    LDA #$B8                    ; BBFF
    STA $02                     ; BC01
    LDA #$01                    ; BC03
    STA $06                     ; BC05
    LDA #$01                    ; BC07
    STA $07                     ; BC09
    JSR QueueScreenBlockX2      ; BC0B
    LDA GemsLeftDigits+1        ; BC0E
    CMP #$00                    ; BC11
    BEQ B1ED_BC16               ; BC13
    RTS                         ; BC15
B1ED_BC16:
    LDA #$0A                    ; BC16
    STA GemsLeftDigits+1        ; BC18
    RTS                         ; BC1B
; data region $3DBC1C-$3DBC1C (unused): bank 1ED: a lone RTS ($60) after the RTS at $BC1B; no branch, jump or pointer reaches it
    .byte $60
IncrementGemsTaken:
; units digit $05D6 + 1 drawn at PPU $06FA; at 10 back to 0 and IncrementGemsTakenTens
    INC GemsTakenDigits         ; BC1D
    LDA GemsTakenDigits         ; BC20
    ASL A                       ; BC23
    TAY                         ; BC24
    LDA B1ED_BBD4,Y             ; BC25
    STA $05                     ; BC28
    LDA B1ED_BBD3,Y             ; BC2A
    STA $04                     ; BC2D
    LDA #$06                    ; BC2F
    STA $03                     ; BC31
    LDA #$FA                    ; BC33
    STA $02                     ; BC35
    LDA #$01                    ; BC37
    STA $06                     ; BC39
    LDA #$01                    ; BC3B
    STA $07                     ; BC3D
    JSR QueueScreenBlockX2      ; BC3F
    LDA GemsTakenDigits         ; BC42
    CMP #$0A                    ; BC45
    BEQ B1ED_BC4A               ; BC47
    RTS                         ; BC49
B1ED_BC4A:
    LDA #$00                    ; BC4A
    STA GemsTakenDigits         ; BC4C
    JSR IncrementGemsTakenTens  ; BC4F
    RTS                         ; BC52
IncrementGemsTakenTens:
; $05D7 + 1 drawn at PPU $06F8
    INC GemsTakenDigits+1       ; BC53
    LDA GemsTakenDigits+1       ; BC56
    ASL A                       ; BC59
    TAY                         ; BC5A
    LDA B1ED_BBD4,Y             ; BC5B
    STA $05                     ; BC5E
    LDA B1ED_BBD3,Y             ; BC60
    STA $04                     ; BC63
    LDA #$06                    ; BC65
    STA $03                     ; BC67
    LDA #$F8                    ; BC69
    STA $02                     ; BC6B
    LDA #$01                    ; BC6D
    STA $06                     ; BC6F
    LDA #$01                    ; BC71
    STA $07                     ; BC73
    JSR QueueScreenBlockX2      ; BC75
    RTS                         ; BC78
ScoreTargetCell:
; by the type of target cell $058B: 0 adds 1 to $05D8, 5 adds 4, 6 adds 5, 7 adds 6 (sound $10), 8 adds 8 (sound $14); then DrawCounterDigit05D8
    LDY TargetCell              ; BC79
    LDA CellTypes,Y             ; BC7C
    CMP #$00                    ; BC7F
    BEQ B1ED_BC97               ; BC81
    CMP #$05                    ; BC83
    BEQ B1ED_BC9E               ; BC85
    CMP #$06                    ; BC87
    BEQ B1ED_BCB0               ; BC89
    CMP #$07                    ; BC8B
    BEQ B1ED_BCC2               ; BC8D
    CMP #$08                    ; BC8F
    BEQ B1ED_BCD4               ; BC91
    JSR DrawCounterDigit05D8    ; BC93
    RTS                         ; BC96
B1ED_BC97:
    INC ScoreDigits             ; BC97
    JSR DrawCounterDigit05D8    ; BC9A
    RTS                         ; BC9D
B1ED_BC9E:
    LDA #$10                    ; BC9E
    STA SndRequest              ; BCA0
    LDA ScoreDigits             ; BCA3
    CLC                         ; BCA6
    ADC #$04                    ; BCA7
    STA ScoreDigits             ; BCA9
    JSR DrawCounterDigit05D8    ; BCAC
    RTS                         ; BCAF
B1ED_BCB0:
    LDA #$10                    ; BCB0
    STA SndRequest              ; BCB2
    LDA ScoreDigits             ; BCB5
    CLC                         ; BCB8
    ADC #$05                    ; BCB9
    STA ScoreDigits             ; BCBB
    JSR DrawCounterDigit05D8    ; BCBE
    RTS                         ; BCC1
B1ED_BCC2:
    LDA #$10                    ; BCC2
    STA SndRequest              ; BCC4
    LDA ScoreDigits             ; BCC7
    CLC                         ; BCCA
    ADC #$06                    ; BCCB
    STA ScoreDigits             ; BCCD
    JSR DrawCounterDigit05D8    ; BCD0
    RTS                         ; BCD3
B1ED_BCD4:
    LDA #$14                    ; BCD4
    STA SndRequest              ; BCD6
    LDA ScoreDigits             ; BCD9
    CLC                         ; BCDC
    ADC #$08                    ; BCDD
    STA ScoreDigits             ; BCDF
    JSR DrawCounterDigit05D8    ; BCE2
    RTS                         ; BCE5
DrawCounterDigit05D8:
; carries $05D8 past 9 into DrawCounterDigit05D9, queues the digit block for $05D8 at screen offset $06CC
    LDA ScoreDigits             ; BCE6
    CMP #$0A                    ; BCE9
    BCC B1ED_BCF9               ; BCEB
    LDA ScoreDigits             ; BCED
    SEC                         ; BCF0
    SBC #$0A                    ; BCF1
    STA ScoreDigits             ; BCF3
    JSR DrawCounterDigit05D9    ; BCF6
B1ED_BCF9:
    LDA ScoreDigits             ; BCF9
    ASL A                       ; BCFC
    TAY                         ; BCFD
    LDA B1ED_BBD4,Y             ; BCFE
    STA $05                     ; BD01
    LDA B1ED_BBD3,Y             ; BD03
    STA $04                     ; BD06
    LDA #$06                    ; BD08
    STA $03                     ; BD0A
    LDA #$CC                    ; BD0C
    STA $02                     ; BD0E
    LDA #$01                    ; BD10
    STA $06                     ; BD12
    LDA #$01                    ; BD14
    STA $07                     ; BD16
    JSR QueueScreenBlockX2      ; BD18
    LDA ScoreDigits             ; BD1B
    CMP #$0A                    ; BD1E
    BEQ B1ED_BD23               ; BD20
    RTS                         ; BD22
B1ED_BD23:
    LDA #$00                    ; BD23
    STA ScoreDigits             ; BD25
    JSR DrawCounterDigit05D9    ; BD28
    RTS                         ; BD2B
DrawCounterDigit05D9:
; $05D9 + 1, queues its digit block at offset $06CA; carries past 9
    INC ScoreDigits+1           ; BD2C
RedrawCounterDigit05D9:
; DrawCounterDigit05D9 without the + 1: queues digit $05D9 at offset $06CA
    LDA ScoreDigits+1           ; BD2F
    ASL A                       ; BD32
    TAY                         ; BD33
    LDA B1ED_BBD4,Y             ; BD34
    STA $05                     ; BD37
    LDA B1ED_BBD3,Y             ; BD39
    STA $04                     ; BD3C
    LDA #$06                    ; BD3E
    STA $03                     ; BD40
    LDA #$CA                    ; BD42
    STA $02                     ; BD44
    LDA #$01                    ; BD46
    STA $06                     ; BD48
    LDA #$01                    ; BD4A
    STA $07                     ; BD4C
    JSR QueueScreenBlockX2      ; BD4E
    LDA ScoreDigits+1           ; BD51
    CMP #$0A                    ; BD54
    BEQ B1ED_BD59               ; BD56
    RTS                         ; BD58
B1ED_BD59:
    LDA #$00                    ; BD59
    STA ScoreDigits+1           ; BD5B
    JSR DrawCounterDigit05DA    ; BD5E
    RTS                         ; BD61
DrawCounterDigit05DA:
; $05DA + 1, queues its digit at offset $06C8; past 9 back to 0 and DrawCounterDigit05DB
    INC ScoreDigits+2           ; BD62
RedrawCounterDigit05DA:
; DrawCounterDigit05DA without the + 1
    LDA ScoreDigits+2           ; BD65
    ASL A                       ; BD68
    TAY                         ; BD69
    LDA B1ED_BBD4,Y             ; BD6A
    STA $05                     ; BD6D
    LDA B1ED_BBD3,Y             ; BD6F
    STA $04                     ; BD72
    LDA #$06                    ; BD74
    STA $03                     ; BD76
    LDA #$C8                    ; BD78
    STA $02                     ; BD7A
    LDA #$01                    ; BD7C
    STA $06                     ; BD7E
    LDA #$01                    ; BD80
    STA $07                     ; BD82
    JSR QueueScreenBlockX2      ; BD84
    LDA ScoreDigits+2           ; BD87
    CMP #$0A                    ; BD8A
    BEQ B1ED_BD8F               ; BD8C
    RTS                         ; BD8E
B1ED_BD8F:
    LDA #$00                    ; BD8F
    STA ScoreDigits+2           ; BD91
    JSR DrawCounterDigit05DB    ; BD94
    RTS                         ; BD97
DrawCounterDigit05DB:
; $05DB + 1, queues its digit at offset $06C6; past 9 back to 0
    INC ScoreDigits+3           ; BD98
RedrawCounterDigit05DB:
; DrawCounterDigit05DB without the + 1
    LDA ScoreDigits+3           ; BD9B
    ASL A                       ; BD9E
    TAY                         ; BD9F
    LDA B1ED_BBD4,Y             ; BDA0
    STA $05                     ; BDA3
    LDA B1ED_BBD3,Y             ; BDA5
    STA $04                     ; BDA8
    LDA #$06                    ; BDAA
    STA $03                     ; BDAC
    LDA #$C6                    ; BDAE
    STA $02                     ; BDB0
    LDA #$01                    ; BDB2
    STA $06                     ; BDB4
    LDA #$01                    ; BDB6
    STA $07                     ; BDB8
    JSR QueueScreenBlockX2      ; BDBA
    LDA ScoreDigits+3           ; BDBD
    CMP #$0A                    ; BDC0
    BEQ B1ED_BDC5               ; BDC2
    RTS                         ; BDC4
B1ED_BDC5:
    LDA #$00                    ; BDC5
    STA ScoreDigits+3           ; BDC7
    RTS                         ; BDCA
SpawnExitWhenGemsDone:
; while $05DC = 0 and both gems-left digits $05D4/$05D5 are $0A: after 60 frames $05DC = 1 and SpawnType7Slots2to8 at a random mowed cell (not the target cell)
    LDA LevelEndState           ; BDCB
    CMP #$01                    ; BDCE
    BCS B1ED_BE2D               ; BDD0
    LDA GemsLeftDigits          ; BDD2
    CMP #$0A                    ; BDD5
    BNE B1ED_BE2D               ; BDD7
    LDA GemsLeftDigits+1        ; BDD9
    CMP #$0A                    ; BDDC
    BNE B1ED_BE2D               ; BDDE
    INC ExitDelay               ; BDE0
    LDA ExitDelay               ; BDE3
    CMP #$3C                    ; BDE6
    BCC B1ED_BE2D               ; BDE8
    LDA #$00                    ; BDEA
    STA ExitDelay               ; BDEC
    LDA #$01                    ; BDEF
    STA LevelEndState           ; BDF1
B1ED_BDF4:
    JSR RandomNext              ; BDF4
    LDA RandomSeed              ; BDF7
    AND #$7F                    ; BDF9
    STA ScratchCell             ; BDFB
    CMP TargetCell              ; BDFE
    BEQ B1ED_BDF4               ; BE01
    LDY ScratchCell             ; BE03
    LDA CellTypes,Y             ; BE06
    CMP #$02                    ; BE09
    BNE B1ED_BDF4               ; BE0B
    LDA ScratchCell             ; BE0D
    ASL A                       ; BE10
    TAY                         ; BE11
    LDA B1ED_B2B0,Y             ; BE12
    STA SpawnX                  ; BE15
    LDA B1ED_B2AF,Y             ; BE18
    STA SpawnY                  ; BE1B
    LDA #$00                    ; BE1E
    STA SpawnXHi                ; BE20
    STA SpawnYHi                ; BE23
    STA SpawnAction             ; BE26
    JSR SpawnType7Slots2to8     ; BE29
    RTS                         ; BE2C
B1ED_BE2D:
    RTS                         ; BE2D
CheckPlayerHitByClass5:
; player hit (bit 6 of $09E0) by a hit-class-5 object: $05DC = 2, then runs into DecrementCounter05D1
    LDA ObjHitBy,X              ; BE2E
    AND #$40                    ; BE31
    BEQ B1ED_BE2D               ; BE33
    LDA ObjHitBy,X              ; BE35
    AND #$3F                    ; BE38
    TAY                         ; BE3A
    LDA ObjHitClass,Y           ; BE3B
    CMP #$05                    ; BE3E
    BNE B1ED_BE2D               ; BE40
    LDA #$02                    ; BE42
    STA LevelEndState           ; BE44
DecrementCounter05D1:
; sound $11, $05D1 - 1, draws its digit at offset $06A2, $05D8 + 1 (DrawCounterDigit05D8)
    LDA #$11                    ; BE47
    STA SndRequest              ; BE49
    DEC ClockDigits             ; BE4C
    LDA ClockDigits             ; BE4F
    ASL A                       ; BE52
    TAY                         ; BE53
    LDA B1ED_BB0D,Y             ; BE54
    STA $05                     ; BE57
    LDA B1ED_BB0C,Y             ; BE59
    STA $04                     ; BE5C
    LDA #$06                    ; BE5E
    STA $03                     ; BE60
    LDA #$A2                    ; BE62
    STA $02                     ; BE64
    LDA #$01                    ; BE66
    STA $06                     ; BE68
    LDA #$02                    ; BE6A
    STA $07                     ; BE6C
    JSR QueueScreenBlockX2      ; BE6E
    INC ScoreDigits             ; BE71
    JSR DrawCounterDigit05D8    ; BE74
    LDA ClockDigits             ; BE77
    CMP #$00                    ; BE7A
    BEQ B1ED_BE7F               ; BE7C
    RTS                         ; BE7E
B1ED_BE7F:
    LDA ClockDigits+1           ; BE7F
    CMP #$00                    ; BE82
    BEQ B1ED_BEB4               ; BE84
    DEC ClockDigits+1           ; BE86
    LDA ClockDigits+1           ; BE89
    ASL A                       ; BE8C
    TAY                         ; BE8D
    LDA B1ED_BB0D,Y             ; BE8E
    STA $05                     ; BE91
    LDA B1ED_BB0C,Y             ; BE93
    STA $04                     ; BE96
    LDA #$06                    ; BE98
    STA $03                     ; BE9A
    LDA #$A0                    ; BE9C
    STA $02                     ; BE9E
    LDA #$01                    ; BEA0
    STA $06                     ; BEA2
    LDA #$02                    ; BEA4
    STA $07                     ; BEA6
    JSR QueueScreenBlockX2      ; BEA8
    LDA #$0A                    ; BEAB
    STA ClockDigits             ; BEAD
    JMP DecrementCounter05D1    ; BEB0
; data region $3DBEB3-$3DBEB3 (unused): bank 1ED: a lone RTS ($60) after the JMP at $BEB0; no branch, jump or pointer reaches it
    .byte $60
B1ED_BEB4:
    LDA ClockDigits+2           ; BEB4
    CMP #$00                    ; BEB7
    BEQ B1ED_BEE9               ; BEB9
    DEC ClockDigits+2           ; BEBB
    LDA ClockDigits+2           ; BEBE
    ASL A                       ; BEC1
    TAY                         ; BEC2
    LDA B1ED_BB0D,Y             ; BEC3
    STA $05                     ; BEC6
    LDA B1ED_BB0C,Y             ; BEC8
    STA $04                     ; BECB
    LDA #$06                    ; BECD
    STA $03                     ; BECF
    LDA #$9C                    ; BED1
    STA $02                     ; BED3
    LDA #$01                    ; BED5
    STA $06                     ; BED7
    LDA #$02                    ; BED9
    STA $07                     ; BEDB
    JSR QueueScreenBlockX2      ; BEDD
    LDA #$06                    ; BEE0
    STA ClockDigits+1           ; BEE2
    JMP B1ED_BE7F               ; BEE5
; data region $3DBEE8-$3DBEE8 (unused): bank 1ED: a lone RTS ($60) after the JMP at $BEE5; no branch, jump or pointer reaches it
    .byte $60
B1ED_BEE9:
    JSR ClearAllObjects         ; BEE9
    JSR SpawnType10Slots2to8    ; BEEC
    RTS                         ; BEEF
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
