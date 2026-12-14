; Lawn Gems -- bank $1ED, file $3DA000-$3DBFFF, CPU $A000-$BFFF
; code 7119 bytes, CPU data 551, graphics 0, untouched 1182
.segment "BANK_1ED"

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
    LDA $05DC                   ; A04A
    CMP #$02                    ; A04D
    BEQ B1ED_A07A               ; A04F
    JSR CheckPlayerHitByClass4  ; A051
    JSR CheckPlayerHitByClass6  ; A054
    JSR CheckPlayerHitByClass5  ; A057
    JSR SpawnExitWhenGemsDone   ; A05A
    JSR CheckPlayerHitByClass2or8; A05D
    JSR CheckPlayerHitByClass7  ; A060
    LDA $057A                   ; A063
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
    LDA $05C8                   ; A0A7
    CMP #$02                    ; A0AA
    BEQ B1ED_A0A3               ; A0AC
    LDA #$01                    ; A0AE
    STA $0626                   ; A0B0
    LDA #<B1ED_A097             ; A0B3
    STA $0A00,X                 ; A0B5
    LDA #>B1ED_A097             ; A0B8
    STA $0A10,X                 ; A0BA
    JSR CheckAnimLastTick       ; A0BD
    BNE B1ED_A09F               ; A0C0
    JSR ClearObject             ; A0C2
    JSR DrawMowedCellAtPlayer   ; A0C5
    LDA $05CA                   ; A0C8
    STA $0C08                   ; A0CB
    LDA $0570                   ; A0CE
    CLC                         ; A0D1
    ADC #$10                    ; A0D2
    STA $0C06                   ; A0D4
    LDA $0582                   ; A0D7
    CMP #$00                    ; A0DA
    BNE B1ED_A0F4               ; A0DC
    LDA $0580                   ; A0DE
    CMP #$01                    ; A0E1
    BEQ B1ED_A0FC               ; A0E3
    LDA $05CA                   ; A0E5
    STA $0C08                   ; A0E8
    LDA $0570                   ; A0EB
    CLC                         ; A0EE
    ADC #$10                    ; A0EF
    STA $0C06                   ; A0F1
B1ED_A0F4:
    LDA #$02                    ; A0F4
    LDY $058B                   ; A0F6
    STA $066D,Y                 ; A0F9
B1ED_A0FC:
    LDA #$00                    ; A0FC
    STA $0C09                   ; A0FE
B1ED_A101:
    STA $0C07                   ; A101
    LDA #$00                    ; A104
    STA $0C02                   ; A106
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
    STA $05E4                   ; A129
    STA $057A                   ; A12C
    STA $0582                   ; A12F
    LDA #$00                    ; A132
    STA $058F                   ; A134
    RTS                         ; A137
FinishPlayerGameOver:
; player handler pointer $A09B; on the last animation tick (CheckAnimLastTick) queues the 4 x 1 block $0854 at PPU $0626, DrawStatusIcon06AC, ClearAllObjects, $05DC = 2, SpawnType9
    LDA #<B1ED_A09B             ; A138
    STA $0A00,X                 ; A13A
    LDA #>B1ED_A09B             ; A13D
    STA $0A10,X                 ; A13F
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
    STA $05DC                   ; A16A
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
    STA $0585                   ; A1A3
    LDA #$01                    ; A1A6
    STA $05B3                   ; A1A8
    JSR FindPlayerTargetCell    ; A1AB
    LDA $0580                   ; A1AE
    CMP #$01                    ; A1B1
    BEQ HeldOther               ; A1B3
StepPlayerLeft:
; $057A = 1, $0582 + 1; after 16 frames DrawMowedCellAtPlayer (unless $0586) and the step ends; else handler $A035 and X speed -1
    LDA #$01                    ; A1B5
    STA $057A                   ; A1B7
    INC $0582                   ; A1BA
    LDA $0582                   ; A1BD
    CMP #$11                    ; A1C0
    BCC B1ED_A1D7               ; A1C2
    LDA $0586                   ; A1C4
    CMP #$00                    ; A1C7
    BNE B1ED_A1CE               ; A1C9
    JSR DrawMowedCellAtPlayer   ; A1CB
B1ED_A1CE:
    LDA #$00                    ; A1CE
    STA $0582                   ; A1D0
    STA $057A                   ; A1D3
    RTS                         ; A1D6
B1ED_A1D7:
    LDA #<B1ED_A035             ; A1D7
    STA $0A00,X                 ; A1D9
    LDA #>B1ED_A035             ; A1DC
    STA $0A10,X                 ; A1DE
    LDA #$00                    ; A1E1
    STA $0940,X                 ; A1E3
    LDA #$FF                    ; A1E6
    STA $0950,X                 ; A1E8
    LDA #$FF                    ; A1EB
    STA $0960,X                 ; A1ED
    RTS                         ; A1F0
HeldRight:
    LDA EVTXPosiL,X             ; A1F1
    CMP #$E8                    ; A1F4
    BCS B1ED_A248               ; A1F6
    LDA #$01                    ; A1F8
    STA $0585                   ; A1FA
    LDA #$02                    ; A1FD
    STA $05B3                   ; A1FF
    JSR FindPlayerTargetCell    ; A202
    LDA $0580                   ; A205
    CMP #$01                    ; A208
    BEQ HeldOther               ; A20A
StepPlayerRight:
; $057A = 2: as StepPlayerLeft with handler $A039 and X speed +1
    LDA #$02                    ; A20C
    STA $057A                   ; A20E
    INC $0582                   ; A211
    LDA $0582                   ; A214
    CMP #$11                    ; A217
    BCC B1ED_A22E               ; A219
    LDA $0586                   ; A21B
    CMP #$00                    ; A21E
    BNE B1ED_A225               ; A220
    JSR DrawMowedCellAtPlayer   ; A222
B1ED_A225:
    LDA #$00                    ; A225
    STA $0582                   ; A227
    STA $057A                   ; A22A
    RTS                         ; A22D
B1ED_A22E:
    LDA #<B1ED_A039             ; A22E
    STA $0A00,X                 ; A230
    LDA #>B1ED_A039             ; A233
    STA $0A10,X                 ; A235
    LDA #$00                    ; A238
    STA $0940,X                 ; A23A
    LDA #$01                    ; A23D
    STA $0950,X                 ; A23F
    LDA #$00                    ; A242
    STA $0960,X                 ; A244
    RTS                         ; A247
B1ED_A248:
    RTS                         ; A248
HeldUp:
    LDA EVTYPosiL,X             ; A249
    CMP #$28                    ; A24C
    BEQ B1ED_A248               ; A24E
    LDA #$02                    ; A250
    STA $0585                   ; A252
    LDA #$00                    ; A255
    STA $05B3                   ; A257
    JSR FindPlayerTargetCell    ; A25A
    LDA $0580                   ; A25D
    CMP #$01                    ; A260
    BEQ B1ED_A248               ; A262
StepPlayerUp:
; $057A = 3: as StepPlayerLeft with handler $A03D and Y speed -1
    LDA #$03                    ; A264
    STA $057A                   ; A266
    INC $0582                   ; A269
    LDA $0582                   ; A26C
    CMP #$11                    ; A26F
    BCC B1ED_A286               ; A271
    LDA $0586                   ; A273
    CMP #$00                    ; A276
    BNE B1ED_A27D               ; A278
    JSR DrawMowedCellAtPlayer   ; A27A
B1ED_A27D:
    LDA #$00                    ; A27D
    STA $0582                   ; A27F
    STA $057A                   ; A282
    RTS                         ; A285
B1ED_A286:
    LDA #<B1ED_A03D             ; A286
    STA $0A00,X                 ; A288
    LDA #>B1ED_A03D             ; A28B
    STA $0A10,X                 ; A28D
    LDA #$00                    ; A290
    STA $0910,X                 ; A292
    LDA #$FF                    ; A295
    STA $0920,X                 ; A297
    LDA #$FF                    ; A29A
    STA $0930,X                 ; A29C
    RTS                         ; A29F
B1ED_A2A0:
    RTS                         ; A2A0
HeldDown:
    LDA EVTYPosiL,X             ; A2A1
    CMP #$B8                    ; A2A4
    BCS B1ED_A2A0               ; A2A6
    LDA #$03                    ; A2A8
    STA $0585                   ; A2AA
    LDA #$00                    ; A2AD
    STA $05B3                   ; A2AF
    JSR FindPlayerTargetCell    ; A2B2
    LDA $0580                   ; A2B5
    CMP #$01                    ; A2B8
    BEQ B1ED_A2A0               ; A2BA
StepPlayerDown:
; $057A = 4: as StepPlayerLeft with handler $A031 and Y speed +1
    LDA #$04                    ; A2BC
    STA $057A                   ; A2BE
    INC $0582                   ; A2C1
    LDA $0582                   ; A2C4
    CMP #$11                    ; A2C7
    BCC B1ED_A2DE               ; A2C9
    LDA $0586                   ; A2CB
    CMP #$00                    ; A2CE
    BNE B1ED_A2D5               ; A2D0
    JSR DrawMowedCellAtPlayer   ; A2D2
B1ED_A2D5:
    LDA #$00                    ; A2D5
    STA $0582                   ; A2D7
    STA $057A                   ; A2DA
    RTS                         ; A2DD
B1ED_A2DE:
    LDA #<B1ED_A031             ; A2DE
    STA $0A00,X                 ; A2E0
    LDA #>B1ED_A031             ; A2E3
    STA $0A10,X                 ; A2E5
    LDA #$00                    ; A2E8
    STA $0910,X                 ; A2EA
    LDA #$01                    ; A2ED
    STA $0920,X                 ; A2EF
    LDA #$00                    ; A2F2
    STA $0930,X                 ; A2F4
    RTS                         ; A2F7
B1ED_A2F8:
    RTS                         ; A2F8
FindPlayerTargetCell:
; target X/Y from the player position and the direction table $A4AC ($0585), then searches the cell coordinate tables ($058B)
    LDA $0582                   ; A2F9
    CMP #$00                    ; A2FC
    BNE B1ED_A2F8               ; A2FE
    LDA #$FF                    ; A300
    STA $058B                   ; A302
    LDA $0585                   ; A305
    ASL A                       ; A308
    TAY                         ; A309
    LDA B1ED_A4AD,Y             ; A30A
    STA $057E                   ; A30D
    LDA B1ED_A4AC,Y             ; A310
    STA $057F                   ; A313
    LDA EVTXPosiL,X             ; A316
    STA $05CA                   ; A319
    SEC                         ; A31C
    SBC $057E                   ; A31D
    STA $057E                   ; A320
    LDA EVTYPosiL,X             ; A323
    STA $0570                   ; A326
    SEC                         ; A329
    SBC $057F                   ; A32A
    STA $057F                   ; A32D
B1ED_A330:
    INC $058B                   ; A330
    LDA $058B                   ; A333
    CMP #$7E                    ; A336
    BCS B1ED_A353               ; A338
    LDA $058B                   ; A33A
    ASL A                       ; A33D
    TAY                         ; A33E
    LDA B1ED_B2B0,Y             ; A33F
    CMP $057E                   ; A342
    BNE B1ED_A330               ; A345
    LDA B1ED_B2AF,Y             ; A347
    CMP $057F                   ; A34A
    BNE B1ED_A330               ; A34D
    JSR CheckPlayerTargetCell   ; A34F
    RTS                         ; A352
B1ED_A353:
    LDA $058B                   ; A353
    SEC                         ; A356
    SBC #$7E                    ; A357
    STA $0583                   ; A359
    LDA $0583                   ; A35C
    ASL A                       ; A35F
    TAY                         ; A360
    LDA B1ED_B3AC,Y             ; A361
    CMP $057E                   ; A364
    BNE B1ED_A330               ; A367
    LDA B1ED_B3AB,Y             ; A369
    CMP $057F                   ; A36C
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
    LDA $05C8                   ; A385
    CMP #$02                    ; A388
    BEQ B1ED_A375               ; A38A
    LDY $058B                   ; A38C
    LDA $066D,Y                 ; A38F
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
    LDA $058F                   ; A3B2
    CMP #$00                    ; A3B5
    BEQ AllowStepNoMowDraw      ; A3B7
    LDA #$00                    ; A3B9
    STA $058F                   ; A3BB
    LDA $05BA                   ; A3BE
    CMP #$01                    ; A3C1
    BEQ B1ED_A3D2               ; A3C3
    JSR ReleaseType4AsType1Object; A3C5
    JSR AllowStepNoMowDraw      ; A3C8
    RTS                         ; A3CB
B1ED_A3CC:
    LDA #$01                    ; A3CC
    STA $0580                   ; A3CE
    RTS                         ; A3D1
B1ED_A3D2:
    JSR ReleaseType4AsType13Object; A3D2
    JSR AllowStepNoMowDraw      ; A3D5
    RTS                         ; A3D8
AllowStepNoMowDraw:
; $0580 = 0 (the step may go on), $0586 = 1 (no mowed block drawn when it ends)
    LDA #$01                    ; A3D9
    STA $0586                   ; A3DB
    LDA #$00                    ; A3DE
    STA $0580                   ; A3E0
    RTS                         ; A3E3
B1ED_A3E4:
    LDA $05B3                   ; A3E4
    CMP #$00                    ; A3E7
    BEQ B1ED_A440               ; A3E9
    JSR CheckPushDestination    ; A3EB
    LDA $05C6                   ; A3EE
    CMP #$00                    ; A3F1
    BEQ B1ED_A440               ; A3F3
    JSR ScoreAndMowTarget       ; A3F5
    LDA #$01                    ; A3F8
    STA $05B3                   ; A3FA
    LDY $058B                   ; A3FD
    LDA #$02                    ; A400
    STA $066D,Y                 ; A402
    JSR SpawnType2AheadOfObject ; A405
    JSR FindType4AtPosition     ; A408
    JSR DrawMowedCellAtPlayer   ; A40B
    RTS                         ; A40E
ScoreAndMowTarget:
; ScoreTargetCell; for a cell type other than 0 and 4 also DecrementGemsLeft and IncrementGemsTaken; then MowTargetCell (with ReleaseType4AsType1Object or ReleaseType4AsType13Object first when $058F is set)
    JSR ScoreTargetCell         ; A40F
    LDY $058B                   ; A412
    LDA $066D,Y                 ; A415
    CMP #$00                    ; A418
    BEQ B1ED_A426               ; A41A
    CMP #$04                    ; A41C
    BEQ B1ED_A426               ; A41E
    JSR DecrementGemsLeft       ; A420
    JSR IncrementGemsTaken      ; A423
B1ED_A426:
    LDA $058F                   ; A426
    CMP #$00                    ; A429
    BEQ MowTargetCell           ; A42B
    LDA #$00                    ; A42D
    STA $058F                   ; A42F
    LDA $05BA                   ; A432
    CMP #$01                    ; A435
    BEQ B1ED_A449               ; A437
    JSR ReleaseType4AsType1Object; A439
    JSR MowTargetCell           ; A43C
    RTS                         ; A43F
B1ED_A440:
    LDA #$01                    ; A440
    STA $0586                   ; A442
    STA $0580                   ; A445
    RTS                         ; A448
B1ED_A449:
    JSR ReleaseType4AsType13Object; A449
    JSR MowTargetCell           ; A44C
    RTS                         ; A44F
MowTargetCell:
; FindType4AbovePlayer; then $0580 = $0586 = 0 and the target cell $058B becomes type 2 (mowed)
    JSR FindType4AbovePlayer    ; A450
    LDA #$00                    ; A453
    STA $0586                   ; A455
    STA $0580                   ; A458
    LDY $058B                   ; A45B
    LDA #$02                    ; A45E
    STA $066D,Y                 ; A460
    RTS                         ; A463
DrawMowedCellAtPlayer:
; queues the 2x2 block at offset $0908 at the cell ($057F-8,$057E-8) the player just left
    LDA $057F                   ; A464
    SEC                         ; A467
    SBC #$08                    ; A468
    STA $05DF                   ; A46A
    LSR A                       ; A46D
    LSR A                       ; A46E
    LSR A                       ; A46F
    LSR A                       ; A470
    LSR A                       ; A471
    STA $03                     ; A472
    LDA $05DF                   ; A474
    LSR A                       ; A477
    AND #$0F                    ; A478
    ASL A                       ; A47A
    ASL A                       ; A47B
    ASL A                       ; A47C
    ASL A                       ; A47D
    STA $05DF                   ; A47E
    LDA $057E                   ; A481
    SEC                         ; A484
    SBC #$08                    ; A485
    STA $05DE                   ; A487
    LSR A                       ; A48A
    LSR A                       ; A48B
    STA $05DE                   ; A48C
    LDA $05DE                   ; A48F
    CLC                         ; A492
    ADC $05DF                   ; A493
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
    .byte $00
B1ED_A4AD:
    .byte $10,$00,$F0,$10,$00,$F0,$00
FindType4AbovePlayer:
; searches the type-4 list ($05E7 entries, Y $05FE / X $05E8) for the entry 16 px above ($057F,$057E); if cell $058B - 14 is type 4: flips $05BA, $058F = 1, $05B7 = $058B, CheckSecondType4Above
    LDA #$FF                    ; A4B4
    STA $058C                   ; A4B6
B1ED_A4B9:
    INC $058C                   ; A4B9
    LDA $058C                   ; A4BC
    CMP $05E7                   ; A4BF
    BEQ B1ED_A529               ; A4C2
    LDY $058C                   ; A4C4
    LDA $05FE,Y                 ; A4C7
    CLC                         ; A4CA
    ADC #$10                    ; A4CB
    STA $05AD                   ; A4CD
    CMP $057F                   ; A4D0
    BNE B1ED_A4B9               ; A4D3
    LDA $05E8,Y                 ; A4D5
    CMP $057E                   ; A4D8
    BNE B1ED_A4B9               ; A4DB
    LDA $058B                   ; A4DD
    SEC                         ; A4E0
    SBC #$0E                    ; A4E1
    STA $05B7                   ; A4E3
    TAY                         ; A4E6
    LDA $066D,Y                 ; A4E7
    CMP #$04                    ; A4EA
    BNE B1ED_A4B9               ; A4EC
    LDA $057E                   ; A4EE
    STA $05AB                   ; A4F1
    LDA $057F                   ; A4F4
    STA $05AC                   ; A4F7
    LDA $05BA                   ; A4FA
    CMP #$01                    ; A4FD
    BEQ B1ED_A515               ; A4FF
    LDA #$01                    ; A501
    STA $05BA                   ; A503
    LDA #$01                    ; A506
    STA $058F                   ; A508
    LDA $058B                   ; A50B
    STA $05B7                   ; A50E
    JSR CheckSecondType4Above   ; A511
    RTS                         ; A514
B1ED_A515:
    LDA #$00                    ; A515
    STA $05BA                   ; A517
    LDA #$01                    ; A51A
    STA $058F                   ; A51C
    LDA $058B                   ; A51F
    STA $05B7                   ; A522
    JSR CheckSecondType4Above   ; A525
    RTS                         ; A528
B1ED_A529:
    RTS                         ; A529
ReleaseType4AsType1Object:
; $05E1 = 1, $05B8 = list index $058C: object type 1 (SpawnType1Slots2to8) 16 px above ($05AB,$05AC), the old place drawn with the mowed block $0908 (QueueBlockAtPixel); with $05C1 set also ReleaseType4AsType15Object
    LDA #$01                    ; A52A
    STA $05E1                   ; A52C
    LDA $058C                   ; A52F
    STA $05B8                   ; A532
    LDA $05AB                   ; A535
    STA $0C08                   ; A538
    LDA $05AC                   ; A53B
    SEC                         ; A53E
    SBC #$10                    ; A53F
    STA $0C06                   ; A541
    LDA #$00                    ; A544
    STA $0C07                   ; A546
    STA $0C09                   ; A549
    LDA #$00                    ; A54C
    STA $0C03                   ; A54E
    JSR SpawnType1Slots2to8     ; A551
    LDA $05AB                   ; A554
    SEC                         ; A557
    SBC #$08                    ; A558
    STA $058E                   ; A55A
    LDA $05AC                   ; A55D
    SEC                         ; A560
    SBC #$18                    ; A561
    STA $058D                   ; A563
    LDA #$09                    ; A566
    STA $05                     ; A568
    LDA #$08                    ; A56A
    STA $04                     ; A56C
    JSR QueueBlockAtPixel       ; A56E
    LDA $05B7                   ; A571
    SEC                         ; A574
    SBC #$0E                    ; A575
    STA $05B6                   ; A577
    LDA $05B7                   ; A57A
    STA $0590                   ; A57D
    LDA $05C1                   ; A580
    CMP #$01                    ; A583
    BNE B1ED_A529               ; A585
    JSR ReleaseType4AsType15Object; A587
    LDA #$00                    ; A58A
    STA $05C1                   ; A58C
    RTS                         ; A58F
ReleaseType4AsType13Object:
; as ReleaseType4AsType1Object with $05E2, $05BE, action 1 and SpawnType13Slots2to8
    LDA #$01                    ; A590
    STA $05E2                   ; A592
    LDA $058C                   ; A595
    STA $05BE                   ; A598
    LDA $05AB                   ; A59B
    STA $0C08                   ; A59E
    LDA $05AC                   ; A5A1
    SEC                         ; A5A4
    SBC #$10                    ; A5A5
    STA $0C06                   ; A5A7
    LDA #$00                    ; A5AA
    STA $0C07                   ; A5AC
    STA $0C09                   ; A5AF
    LDA #$01                    ; A5B2
    STA $0C03                   ; A5B4
    JSR SpawnType13Slots2to8    ; A5B7
    LDA $05AB                   ; A5BA
    SEC                         ; A5BD
    SBC #$08                    ; A5BE
    STA $058E                   ; A5C0
    LDA $05AC                   ; A5C3
    SEC                         ; A5C6
    SBC #$18                    ; A5C7
    STA $058D                   ; A5C9
    LDA #$09                    ; A5CC
    STA $05                     ; A5CE
    LDA #$08                    ; A5D0
    STA $04                     ; A5D2
    JSR QueueBlockAtPixel       ; A5D4
    LDA $05B7                   ; A5D7
    SEC                         ; A5DA
    SBC #$0E                    ; A5DB
    STA $05BC                   ; A5DD
    LDA $05B7                   ; A5E0
    STA $05BD                   ; A5E3
    LDA $05C1                   ; A5E6
    CMP #$01                    ; A5E9
    BNE B1ED_A5F5               ; A5EB
    JSR ReleaseType4AsType15Object; A5ED
    LDA #$00                    ; A5F0
    STA $05C1                   ; A5F2
B1ED_A5F5:
    RTS                         ; A5F5
B1ED_A5F6:
    .addr B1ED_A5F8             ; A5F6
B1ED_A5F8:
    .addr B1ED_A5FA             ; A5F8
B1ED_A5FA:
    .addr B1ED_A604             ; A5FA
    .addr B1ED_A686             ; A5FC
    .addr B1ED_A67C             ; A5FE
    .addr B1ED_A691             ; A600
    .addr LD9F7                 ; A602
B1ED_A604:
    .addr B1ED_A611             ; A604
    .byte $03,$04,$00,$00,$00,$00,$03,$09,$0F,$15
B1ED_A610:
    RTS                         ; A610
B1ED_A611:
    LDA $05E1                   ; A611
    CMP #$01                    ; A614
    BNE B1ED_A63A               ; A616
    LDA $057A                   ; A618
    CMP #$04                    ; A61B
    BNE B1ED_A62E               ; A61D
    LDA $0582                   ; A61F
    CMP #$04                    ; A622
    BCC B1ED_A610               ; A624
    LDA #$00                    ; A626
    STA $05E1                   ; A628
    JMP B1ED_A63A               ; A62B
B1ED_A62E:
    LDA $0582                   ; A62E
    CMP #$09                    ; A631
    BCC B1ED_A610               ; A633
    LDA #$00                    ; A635
    STA $05E1                   ; A637
B1ED_A63A:
    INC $05B4                   ; A63A
    LDA $05B4                   ; A63D
    CMP #$09                    ; A640
    BCS B1ED_A65A               ; A642
    LDA #$00                    ; A644
    STA $0910,X                 ; A646
    LDA #$02                    ; A649
    STA $0920,X                 ; A64B
    LDA #$00                    ; A64E
    STA $0930,X                 ; A650
    LDA $05B8                   ; A653
    STA $05C9                   ; A656
    RTS                         ; A659
B1ED_A65A:
    JSR SettleOrDropType1Object ; A65A
    RTS                         ; A65D
DrawType4BlockAtObject:
; the type-4 block ($098C) at object X's position minus 8 (QueueBlockAtPixel)
    LDA EVTXPosiL,X             ; A65E
    SEC                         ; A661
    SBC #$08                    ; A662
    STA $058E                   ; A664
    LDA EVTYPosiL,X             ; A667
    SEC                         ; A66A
    SBC #$08                    ; A66B
    STA $058D                   ; A66D
    LDA #$09                    ; A670
    STA $05                     ; A672
    LDA #$8C                    ; A674
    STA $04                     ; A676
    JSR QueueBlockAtPixel       ; A678
    RTS                         ; A67B
B1ED_A67C:
    .addr B1ED_A685             ; A67C
    .byte $10,$01,$00,$00,$00,$00,$FF
B1ED_A685:
    .byte $60
B1ED_A686:
    .addr B1ED_A690             ; A686
    .byte $10,$01,$00,$00,$00,$00,$FF,$60
B1ED_A690:
    .byte $60
B1ED_A691:
    .addr B1ED_A69A             ; A691
    .byte $03,$01,$00,$00,$00,$00,$FF
B1ED_A69A:
    LDA #$00                    ; A69A
    STA $05B4                   ; A69C
    STA $05B9                   ; A69F
    LDA $0625                   ; A6A2
    CMP #$00                    ; A6A5
    BEQ B1ED_A6B3               ; A6A7
    LDA #$01                    ; A6A9
    STA $0571                   ; A6AB
    LDA #$00                    ; A6AE
    STA $0625                   ; A6B0
B1ED_A6B3:
    LDA $05BA                   ; A6B3
    CMP #$01                    ; A6B6
    BNE B1ED_A6D4               ; A6B8
    LDA #$02                    ; A6BA
    LDY $05BC                   ; A6BC
    STA $066D,Y                 ; A6BF
    LDY $05BE                   ; A6C2
    LDA #$00                    ; A6C5
    STA $05E8,Y                 ; A6C7
    STA $05FE,Y                 ; A6CA
    STA $05B9                   ; A6CD
    JSR ClearObject             ; A6D0
    RTS                         ; A6D3
B1ED_A6D4:
    LDA #$02                    ; A6D4
    LDY $05B6                   ; A6D6
    STA $066D,Y                 ; A6D9
    LDY $05B8                   ; A6DC
    LDA #$00                    ; A6DF
    STA $05E8,Y                 ; A6E1
    STA $05FE,Y                 ; A6E4
    STA $05B4                   ; A6E7
    JSR ClearObject             ; A6EA
    RTS                         ; A6ED
QueueBlockAtPixel:
; 2 x 2 block from screen offset ($04) at the cell of pixel X $058E, Y $058D (QueueScreenBlockX2)
    LDA $058D                   ; A6EE
    LSR A                       ; A6F1
    LSR A                       ; A6F2
    LSR A                       ; A6F3
    LSR A                       ; A6F4
    LSR A                       ; A6F5
    STA $03                     ; A6F6
    LDA $058D                   ; A6F8
    LSR A                       ; A6FB
    AND #$0F                    ; A6FC
    ASL A                       ; A6FE
    ASL A                       ; A6FF
    ASL A                       ; A700
    ASL A                       ; A701
    STA $058D                   ; A702
    LDA $058E                   ; A705
    LSR A                       ; A708
    LSR A                       ; A709
    STA $058E                   ; A70A
    LDA $058E                   ; A70D
    CLC                         ; A710
    ADC $058D                   ; A711
    STA $02                     ; A714
    LDA #$02                    ; A716
    STA $06                     ; A718
    LDA #$02                    ; A71A
    STA $07                     ; A71C
    JSR QueueScreenBlockX2      ; A71E
    RTS                         ; A721
SettleOrDropType1Object:
; released type-1 object after a 16 px fall: if cell $0590 + 14 is mowed it falls one more cell (action 0), else cell $0590 = type 4, its old cell $05B6 = 2, sound $16, list entry $05B8 = its X/Y, DrawType4BlockAtObject, ClearObject
    LDA $0590                   ; A722
    CLC                         ; A725
    ADC #$0E                    ; A726
    STA $05B5                   ; A728
    LDY $05B5                   ; A72B
    LDA $066D,Y                 ; A72E
    CMP #$02                    ; A731
    BEQ B1ED_A765               ; A733
    LDA #$04                    ; A735
    LDY $0590                   ; A737
    STA $066D,Y                 ; A73A
    LDA #$02                    ; A73D
    LDY $05B6                   ; A73F
    STA $066D,Y                 ; A742
    LDA #$16                    ; A745
    STA $0CDF                   ; A747
    LDY $05B8                   ; A74A
    LDA EVTXPosiL,X             ; A74D
    STA $05E8,Y                 ; A750
    LDA EVTYPosiL,X             ; A753
    STA $05FE,Y                 ; A756
    JSR DrawType4BlockAtObject  ; A759
    JSR ClearObject             ; A75C
    LDA #$00                    ; A75F
    STA $05B4                   ; A761
    RTS                         ; A764
B1ED_A765:
    LDA #$02                    ; A765
    LDY $05B6                   ; A767
    STA $066D,Y                 ; A76A
    LDA $0590                   ; A76D
    CLC                         ; A770
    ADC #$0E                    ; A771
    STA $0590                   ; A773
    LDA #$00                    ; A776
    STA $05B4                   ; A778
    STA EVTAction,X             ; A77B
    LDA EVTConvert,X            ; A77E
    AND #$8F                    ; A781
    ORA #$80                    ; A783
    STA EVTConvert,X            ; A785
    RTS                         ; A788
SettleOrDropType13Object:
; released type-$0D object (ReleaseType4AsType13Object) after a fall: as SettleOrDropType1Object with cells $05BD/$05BB/$05BC, list entry $05BE and $05B9; when it falls on, action 1
    LDA $05BD                   ; A789
    CLC                         ; A78C
    ADC #$0E                    ; A78D
    STA $05BB                   ; A78F
    LDY $05BB                   ; A792
    LDA $066D,Y                 ; A795
    CMP #$02                    ; A798
    BEQ B1ED_A7CC               ; A79A
    LDA #$04                    ; A79C
    LDY $05BD                   ; A79E
    STA $066D,Y                 ; A7A1
    LDA #$02                    ; A7A4
    LDY $05BC                   ; A7A6
    STA $066D,Y                 ; A7A9
    LDA #$16                    ; A7AC
    STA $0CDF                   ; A7AE
    LDY $05BE                   ; A7B1
    LDA EVTXPosiL,X             ; A7B4
    STA $05E8,Y                 ; A7B7
    LDA EVTYPosiL,X             ; A7BA
    STA $05FE,Y                 ; A7BD
    JSR DrawType4BlockAtObject  ; A7C0
    JSR ClearObject             ; A7C3
    LDA #$00                    ; A7C6
    STA $05B9                   ; A7C8
    RTS                         ; A7CB
B1ED_A7CC:
    LDA #$02                    ; A7CC
    LDY $05BC                   ; A7CE
    STA $066D,Y                 ; A7D1
    LDA $05BD                   ; A7D4
    CLC                         ; A7D7
    ADC #$0E                    ; A7D8
    STA $05BD                   ; A7DA
    LDA #$00                    ; A7DD
    STA $05B9                   ; A7DF
    LDA #$01                    ; A7E2
    STA EVTAction,X             ; A7E4
    LDA EVTConvert,X            ; A7E7
    AND #$8F                    ; A7EA
    ORA #$80                    ; A7EC
    STA EVTConvert,X            ; A7EE
    RTS                         ; A7F1
B1ED_A7F2:
    .addr B1ED_A7F4             ; A7F2
B1ED_A7F4:
    .addr B1ED_A7F6             ; A7F4
B1ED_A7F6:
    .addr B1ED_A7FE             ; A7F6
    .addr B1ED_A880             ; A7F8
    .addr B1ED_A8AA             ; A7FA
    .addr B1ED_A8D4             ; A7FC
B1ED_A7FE:
    .addr B1ED_A836             ; A7FE
    .byte $08,$04,$00,$00,$00,$00,$03,$09,$0F,$15
FinishBlockPush:
; pushed block (object type 2): position into $05C4/$05C5, FindCellAtXY05C4, PlacePushedBlock
    LDA EVTXPosiL,X             ; A80A
    STA $05C4                   ; A80D
    LDA EVTYPosiL,X             ; A810
    STA $05C5                   ; A813
    LDA #$FF                    ; A816
    STA $05BF                   ; A818
    JSR FindCellAtXY05C4        ; A81B
    JSR PlacePushedBlock        ; A81E
    RTS                         ; A821
B1ED_A822:
    LDA #$00                    ; A822
    STA $05B3                   ; A824
    LDA #$00                    ; A827
    STA $05B2                   ; A829
    JSR StopObjectY             ; A82C
    JSR StopObjectX             ; A82F
    JSR FinishBlockPush         ; A832
    RTS                         ; A835
B1ED_A836:
    LDA $05B3                   ; A836
    CMP #$01                    ; A839
    BNE B1ED_A822               ; A83B
    INC $05B2                   ; A83D
    LDA $05B2                   ; A840
    CMP #$09                    ; A843
    BEQ B1ED_A822               ; A845
    LDA $057A                   ; A847
    AND #$03                    ; A84A
    JSR JumpTableA              ; A84C
    .word PushedBlockNoMove     ; A84F
    .word SetPushedBlockSpeedLeft; A851
    .word SetPushedBlockSpeedRight; A853
PushedBlockNoMove:
; JumpTableA entry 0 of the pushed-block handler ($A836) on $057A & 3: RTS
    RTS                         ; A855
SetPushedBlockSpeedLeft:
; entry 1 ($057A = 1, left): $05AF = 0, X speed $0940/$0950/$0960 = -2
    LDA #$00                    ; A856
    STA $05AF                   ; A858
    LDA #$00                    ; A85B
    STA $0940,X                 ; A85D
    LDA #$FE                    ; A860
    STA $0950,X                 ; A862
    LDA #$FF                    ; A865
    STA $0960,X                 ; A867
    RTS                         ; A86A
SetPushedBlockSpeedRight:
; entry 2 (right): $05AF = 1, X speed +2
    LDA #$01                    ; A86B
    STA $05AF                   ; A86D
    LDA #$00                    ; A870
    STA $0940,X                 ; A872
    LDA #$02                    ; A875
    STA $0950,X                 ; A877
    LDA #$00                    ; A87A
    STA $0960,X                 ; A87C
    RTS                         ; A87F
B1ED_A880:
    .addr B1ED_A88C             ; A880
    .byte $03,$04,$00,$00,$00,$00,$03,$09,$0F,$15
B1ED_A88C:
    INC $05AE                   ; A88C
    LDA $05AE                   ; A88F
    CMP #$09                    ; A892
    BCS B1ED_A8A6               ; A894
    LDA #$00                    ; A896
    STA $0910,X                 ; A898
    LDA #$02                    ; A89B
    STA $0920,X                 ; A89D
    LDA #$00                    ; A8A0
    STA $0930,X                 ; A8A2
    RTS                         ; A8A5
B1ED_A8A6:
    JSR SettleOrDropFallingBlock; A8A6
    RTS                         ; A8A9
B1ED_A8AA:
    .addr B1ED_A8B6             ; A8AA
    .byte $03,$04,$00,$00,$00,$00,$03,$09,$0F,$15
B1ED_A8B6:
    .byte $EE,$76,$05,$AD,$76,$05,$C9,$09,$B0,$10,$A9,$00,$9D,$10,$09,$A9
    .byte $02,$9D,$20,$09,$A9,$00,$9D,$30,$09,$60,$20,$D1,$AA,$60
B1ED_A8D4:
    .addr B1ED_A8DD             ; A8D4
    .byte $08,$01,$00,$00,$00,$00,$FF
B1ED_A8DD:
    .byte $20,$16,$EA,$60
B1ED_A8E1:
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
    INC $05BF                   ; A8F6
    LDA $05BF                   ; A8F9
    CMP #$7E                    ; A8FC
    BCS B1ED_A916               ; A8FE
    LDA $05BF                   ; A900
    ASL A                       ; A903
    TAY                         ; A904
    LDA B1ED_B2B0,Y             ; A905
    CMP $05C4                   ; A908
    BNE FindCellAtXY05C4        ; A90B
    LDA B1ED_B2AF,Y             ; A90D
    CMP $05C5                   ; A910
    BNE FindCellAtXY05C4        ; A913
    RTS                         ; A915
B1ED_A916:
    LDA $05BF                   ; A916
    SEC                         ; A919
    SBC #$7E                    ; A91A
    STA $05C0                   ; A91C
    LDA $05C0                   ; A91F
    ASL A                       ; A922
    TAY                         ; A923
    LDA B1ED_B3AC,Y             ; A924
    .byte $CD,$C4,$05,$D0,$CA,$B9,$AB,$B3,$CD,$C5,$05,$D0,$C2,$60
FindType4AtPosition:
; $05C6 = index of the type-4 list entry at Y $05C3, X $05C2 ($05E7 when there is none)
    LDA #$FF                    ; A935
    STA $05C6                   ; A937
B1ED_A93A:
    INC $05C6                   ; A93A
    LDA $05C6                   ; A93D
    CMP $05E7                   ; A940
    BEQ B1ED_A958               ; A943
    LDY $05C6                   ; A945
    LDA $05FE,Y                 ; A948
    CMP $05C3                   ; A94B
    BNE B1ED_A93A               ; A94E
    LDA $05E8,Y                 ; A950
    CMP $05C2                   ; A953
    BNE B1ED_A93A               ; A956
B1ED_A958:
    RTS                         ; A958
CheckPushDestination:
; cell beside the target in the move direction ($05B3 1 left, else right) into $05BF; $05C6 = 1 if it is mowed (CheckCellMowed), 0 at the field edge (X $28/$D8)
    LDA $05B3                   ; A959
    CMP #$01                    ; A95C
    BEQ B1ED_A974               ; A95E
    LDA EVTXPosiL,X             ; A960
    CMP #$D8                    ; A963
    BEQ B1ED_A996               ; A965
    LDA $058B                   ; A967
    CLC                         ; A96A
    ADC #$01                    ; A96B
    STA $05BF                   ; A96D
    JSR CheckCellMowed          ; A970
    RTS                         ; A973
B1ED_A974:
    LDA EVTXPosiL,X             ; A974
    CMP #$28                    ; A977
    BEQ B1ED_A996               ; A979
    LDA $058B                   ; A97B
    SEC                         ; A97E
    SBC #$01                    ; A97F
    STA $05BF                   ; A981
    JSR CheckCellMowed          ; A984
    RTS                         ; A987
CheckCellMowed:
; A = cell: $05C6 = 1 if $066D[cell] is type 2, else 0
    TAY                         ; A988
    LDA $066D,Y                 ; A989
    CMP #$02                    ; A98C
    BNE B1ED_A996               ; A98E
    LDA #$01                    ; A990
    STA $05C6                   ; A992
    RTS                         ; A995
B1ED_A996:
    LDA #$00                    ; A996
    STA $05C6                   ; A998
    RTS                         ; A99B
DrawPushedBlockMove:
; mowed block $0908 at the cell the object left (X - 24, or X + 8 when $057A = 1), then DrawType4BlockAtObject_2
    LDA EVTXPosiL,X             ; A99C
    SEC                         ; A99F
    SBC #$18                    ; A9A0
    STA $058E                   ; A9A2
    LDA EVTYPosiL,X             ; A9A5
    SEC                         ; A9A8
    SBC #$08                    ; A9A9
    STA $058D                   ; A9AB
    STA $05C0                   ; A9AE
    LDA $057A                   ; A9B1
    CMP #$01                    ; A9B4
    BNE B1ED_A9C7               ; A9B6
    LDA EVTXPosiL,X             ; A9B8
    CLC                         ; A9BB
    ADC #$08                    ; A9BC
    STA $058E                   ; A9BE
    LDA $05C0                   ; A9C1
    STA $058D                   ; A9C4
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
    STA $058E                   ; A9D8
    LDA EVTYPosiL,X             ; A9DB
    SEC                         ; A9DE
    SBC #$08                    ; A9DF
    STA $058D                   ; A9E1
    LDA #$09                    ; A9E4
    STA $05                     ; A9E6
    LDA #$8C                    ; A9E8
    STA $04                     ; A9EA
    JSR QueueBlockAtPixel       ; A9EC
    RTS                         ; A9EF
PlacePushedBlock:
; two alternating slots ($0575): cell below $05BF + 14 into $0623 or $0574; mowed below: the object falls (action 1 or 2); else sound $16, cell $05BF = type 4, DrawPushedBlockMove, list entry $05C6 = its X/Y, ClearObject
    LDA $0575                   ; A9F0
    CMP #$00                    ; A9F3
    BEQ B1ED_AA28               ; A9F5
    LDA #$00                    ; A9F7
    STA $0575                   ; A9F9
    LDA $05C6                   ; A9FC
    STA $0577                   ; A9FF
    LDA $05BF                   ; AA02
    CLC                         ; AA05
    ADC #$0E                    ; AA06
    STA $0623                   ; AA08
    TAY                         ; AA0B
    LDA $066D,Y                 ; AA0C
    CMP #$02                    ; AA0F
    BNE B1ED_AA59               ; AA11
    LDA #$00                    ; AA13
    STA $05AE                   ; AA15
    LDA #$01                    ; AA18
    STA EVTAction,X             ; AA1A
    LDA EVTConvert,X            ; AA1D
    AND #$8F                    ; AA20
    ORA #$80                    ; AA22
    STA EVTConvert,X            ; AA24
    RTS                         ; AA27
B1ED_AA28:
    LDA $05C6                   ; AA28
    STA $0578                   ; AA2B
    LDA #$01                    ; AA2E
    STA $0575                   ; AA30
    LDA $05BF                   ; AA33
    CLC                         ; AA36
    ADC #$0E                    ; AA37
    STA $0574                   ; AA39
    TAY                         ; AA3C
    LDA $066D,Y                 ; AA3D
    CMP #$02                    ; AA40
    BNE B1ED_AA59               ; AA42
    LDA #$00                    ; AA44
    STA $0576                   ; AA46
    LDA #$02                    ; AA49
    STA EVTAction,X             ; AA4B
    LDA EVTConvert,X            ; AA4E
    AND #$8F                    ; AA51
    ORA #$80                    ; AA53
    STA EVTConvert,X            ; AA55
    RTS                         ; AA58
B1ED_AA59:
    LDA #$16                    ; AA59
    STA $0CDF                   ; AA5B
    LDY $05BF                   ; AA5E
    LDA #$04                    ; AA61
    STA $066D,Y                 ; AA63
    JSR DrawPushedBlockMove     ; AA66
    LDY $05C6                   ; AA69
    LDA EVTXPosiL,X             ; AA6C
    STA $05E8,Y                 ; AA6F
    LDA EVTYPosiL,X             ; AA72
    STA $05FE,Y                 ; AA75
    JSR ClearObject             ; AA78
    RTS                         ; AA7B
SettleOrDropFallingBlock:
; falling pushed block (cell $0623): mowed cell below: one more cell (action 1); else sound $16, cell = type 4, DrawType4BlockAtObject_2, list entry $0577 = its X/Y, ClearObject
    LDA $0623                   ; AA7C
    CLC                         ; AA7F
    ADC #$0E                    ; AA80
    STA $0623                   ; AA82
    TAY                         ; AA85
    LDA $066D,Y                 ; AA86
    CMP #$02                    ; AA89
    BNE B1ED_AAA2               ; AA8B
    LDA #$00                    ; AA8D
    STA $05AE                   ; AA8F
    LDA #$01                    ; AA92
    STA EVTAction,X             ; AA94
    LDA EVTConvert,X            ; AA97
    AND #$8F                    ; AA9A
    ORA #$80                    ; AA9C
    STA EVTConvert,X            ; AA9E
    RTS                         ; AAA1
B1ED_AAA2:
    LDA #$16                    ; AAA2
    STA $0CDF                   ; AAA4
    LDA #$00                    ; AAA7
    STA $05AE                   ; AAA9
    LDA $0623                   ; AAAC
    SEC                         ; AAAF
    SBC #$0E                    ; AAB0
    STA $0623                   ; AAB2
    TAY                         ; AAB5
    LDA #$04                    ; AAB6
    STA $066D,Y                 ; AAB8
    JSR DrawType4BlockAtObject_2; AABB
    LDY $0577                   ; AABE
    LDA EVTXPosiL,X             ; AAC1
    STA $05E8,Y                 ; AAC4
    LDA EVTYPosiL,X             ; AAC7
    STA $05FE,Y                 ; AACA
    JSR ClearObject             ; AACD
    RTS                         ; AAD0
    .byte $AD,$74,$05,$18,$69,$0E,$8D,$74,$05,$C9,$8D,$B0,$20,$AD,$74,$05
    .byte $A8,$B9,$6D,$06,$C9,$02,$D0,$15,$A9,$00,$8D,$76,$05,$A9,$02,$9D
    .byte $10,$08,$BD,$70,$09,$29,$8F,$09,$80,$9D,$70,$09,$60,$A9,$16,$8D
    .byte $DF,$0C,$AD,$74,$05,$38,$E9,$0E,$8D,$74,$05,$A8,$A9,$04,$99,$6D
    .byte $06,$20,$D2,$A9,$AC,$78,$05,$BD,$70,$08,$99,$E8,$05,$BD,$40,$08
    .byte $99,$FE,$05,$20,$16,$EA,$60
CheckSecondType4Above:
; cell $05B7 - 28: if type 4 and the cell above it is type 4 too, $05C8 = 2; else that cell becomes type 2 ($0622) and FindType4TwoAbovePlayer
    LDA $05B7                   ; AB28
    SEC                         ; AB2B
    SBC #$1C                    ; AB2C
    STA $05C7                   ; AB2E
    TAY                         ; AB31
    LDA $066D,Y                 ; AB32
    CMP #$04                    ; AB35
    BEQ B1ED_AB3A               ; AB37
    RTS                         ; AB39
B1ED_AB3A:
    LDA #$00                    ; AB3A
    STA $0626                   ; AB3C
    LDA $05C7                   ; AB3F
    SEC                         ; AB42
    SBC #$0E                    ; AB43
    STA $05AD                   ; AB45
    TAY                         ; AB48
    LDA $066D,Y                 ; AB49
    CMP #$04                    ; AB4C
    BEQ B1ED_AB62               ; AB4E
    LDA $05C7                   ; AB50
    STA $0622                   ; AB53
    LDY $0622                   ; AB56
    LDA #$02                    ; AB59
    STA $066D,Y                 ; AB5B
    JSR FindType4TwoAbovePlayer ; AB5E
    RTS                         ; AB61
B1ED_AB62:
    LDA #$02                    ; AB62
    STA $05C8                   ; AB64
    RTS                         ; AB67
FindType4TwoAbovePlayer:
; searches the type-4 list for the entry 32 px above ($057F,$057E); found: $05C1 = $0625 = 1 (index in $05B1)
    LDA #$FF                    ; AB68
    STA $05B1                   ; AB6A
B1ED_AB6D:
    INC $05B1                   ; AB6D
    LDA $05B1                   ; AB70
    CMP $05E7                   ; AB73
    BEQ B1ED_ABE1               ; AB76
    LDY $05B1                   ; AB78
    LDA $05FE,Y                 ; AB7B
    CLC                         ; AB7E
    ADC #$20                    ; AB7F
    STA $05AD                   ; AB81
    CMP $057F                   ; AB84
    BNE B1ED_AB6D               ; AB87
    LDA $05E8,Y                 ; AB89
    CMP $057E                   ; AB8C
    BNE B1ED_AB6D               ; AB8F
    LDA #$01                    ; AB91
    STA $05C1                   ; AB93
    LDA #$01                    ; AB96
    STA $0625                   ; AB98
    RTS                         ; AB9B
ReleaseType4AsType15Object:
; $05E3 = 1: type-4 list entry $05B1 becomes object type $0F (SpawnType15Slots2to8) at its position; the place is drawn with the mowed block
    LDA #$01                    ; AB9C
    STA $05E3                   ; AB9E
    LDY $05B1                   ; ABA1
    LDA $05FE,Y                 ; ABA4
    STA $0C06                   ; ABA7
    LDA $05E8,Y                 ; ABAA
    STA $0C08                   ; ABAD
    LDA #$00                    ; ABB0
    STA $0C07                   ; ABB2
    STA $0C09                   ; ABB5
    LDA #$00                    ; ABB8
    STA $0C03                   ; ABBA
    JSR SpawnType15Slots2to8    ; ABBD
    LDY $05B1                   ; ABC0
    LDA $05E8,Y                 ; ABC3
    SEC                         ; ABC6
    SBC #$08                    ; ABC7
    STA $058E                   ; ABC9
    LDA $05FE,Y                 ; ABCC
    SEC                         ; ABCF
    SBC #$08                    ; ABD0
    STA $058D                   ; ABD2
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
    STA $55                     ; AC1F
    LDA #$00                    ; AC21
    STA $58                     ; AC23
    STA $59                     ; AC25
    LDA #$00                    ; AC27
    STA $52                     ; AC29
    JSR LoadStage               ; AC2B
    JSR BiosKeyFun              ; AC2E
    LDA #$02                    ; AC31
    STA $0CDF                   ; AC33
    LDA #$01                    ; AC36
    STA $0579                   ; AC38
    LDA #$00                    ; AC3B
    STA $0583                   ; AC3D
    LDA #$02                    ; AC40
    STA $057B                   ; AC42
    LDA #$C0                    ; AC45
    STA $0C06                   ; AC47
    LDA #$00                    ; AC4A
    STA $0C07                   ; AC4C
    STA $0C08                   ; AC4F
    STA $0C09                   ; AC52
    LDA #$04                    ; AC55
    STA $0C02                   ; AC57
    JSR SpawnPlayer             ; AC5A
    LDA #$C8                    ; AC5D
    STA $0C06                   ; AC5F
    LDA #$00                    ; AC62
    STA $0C07                   ; AC64
    STA $0C09                   ; AC67
    STA $05E0                   ; AC6A
    LDA #$38                    ; AC6D
    STA $0C08                   ; AC6F
    JSR SpawnType11Slots2to8    ; AC72
    LDA #$00                    ; AC75
    STA $05D8                   ; AC77
    STA $05D9                   ; AC7A
    STA $05DA                   ; AC7D
    STA $05DB                   ; AC80
    LDA #$02                    ; AC83
    STA $061E                   ; AC85
    LDA #$FF                    ; AC88
    STA $05E5                   ; AC8A
    LDA #$60                    ; AC8D
    JSR SetStateMajor           ; AC8F
    RTS                         ; AC92
    .byte $60
StateMajor6:
    RTS                         ; AC94
StateMajor2:
    LDA #$FF                    ; AC95
    STA $05D6                   ; AC97
    STA $05D7                   ; AC9A
    LDA #$00                    ; AC9D
    STA $55                     ; AC9F
    LDA #$00                    ; ACA1
    STA $58                     ; ACA3
    STA $59                     ; ACA5
    LDA #$01                    ; ACA7
    STA $52                     ; ACA9
    JSR LoadStage               ; ACAB
    JSR DrawLevelNumber         ; ACAE
    JSR DrawStatusIcon06AC      ; ACB1
    LDA #$00                    ; ACB4
    STA $0579                   ; ACB6
    STA $05B9                   ; ACB9
    STA $0582                   ; ACBC
    STA $05B4                   ; ACBF
    STA $05B0                   ; ACC2
    STA $0573                   ; ACC5
    STA $0582                   ; ACC8
    STA $0619                   ; ACCB
    STA $0621                   ; ACCE
    STA $0624                   ; ACD1
    STA $0625                   ; ACD4
    STA $0626                   ; ACD7
B1ED_ACDA:
    LDY $0579                   ; ACDA
    LDA #$00                    ; ACDD
    STA $066D,Y                 ; ACDF
    INC $0579                   ; ACE2
    LDA $0579                   ; ACE5
    CMP #$8D                    ; ACE8
    BNE B1ED_ACDA               ; ACEA
    LDA #$00                    ; ACEC
    STA $0579                   ; ACEE
    STA $057A                   ; ACF1
    STA $0589                   ; ACF4
    STA $057B                   ; ACF7
    STA $0583                   ; ACFA
    STA $05B2                   ; ACFD
    STA $05BA                   ; AD00
    STA $05B0                   ; AD03
    STA $05C9                   ; AD06
    STA $0571                   ; AD09
    STA $058F                   ; AD0C
    STA $05DC                   ; AD0F
    STA $05DD                   ; AD12
    STA $05E4                   ; AD15
    STA $05C8                   ; AD18
    STA $05E6                   ; AD1B
    LDA #$3B                    ; AD1E
    STA $05D0                   ; AD20
    LDA #$01                    ; AD23
    STA $0575                   ; AD25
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
    LDA $05E5                   ; AD49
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
    STA $0614                   ; AD5D
    JSR DrawCellsType1          ; AD60
    JSR MarkCellsType1          ; AD63
    LDA #$03                    ; AD66
    STA $0614                   ; AD68
    JSR DrawCellsType3          ; AD6B
    JSR MarkCellsType3          ; AD6E
    LDA #$06                    ; AD71
    STA $0614                   ; AD73
    JSR DrawCellsType2          ; AD76
    JSR MarkCellsType2          ; AD79
    LDA #$0D                    ; AD7C
    STA $0614                   ; AD7E
    JSR MarkCellsType4          ; AD81
    JSR DrawCellsType4          ; AD84
    LDA #$0A                    ; AD87
    STA $0614                   ; AD89
    JSR MarkCellsType5          ; AD8C
    LDA #$05                    ; AD8F
    STA $0614                   ; AD91
    JSR MarkCellsType6          ; AD94
    LDA #$03                    ; AD97
    STA $0614                   ; AD99
    JSR MarkCellsType7          ; AD9C
    LDA #$01                    ; AD9F
    STA $0614                   ; ADA1
    JSR MarkCellsType8          ; ADA4
    JSR DrawCellsType8          ; ADA7
    LDA #$0D                    ; ADAA
    STA $05E7                   ; ADAC
    LDA #$06                    ; ADAF
    STA $0617                   ; ADB1
    LDA #$0A                    ; ADB4
    STA $0618                   ; ADB6
    LDA #$05                    ; ADB9
    STA $0615                   ; ADBB
    LDA #$03                    ; ADBE
    STA $0616                   ; ADC0
    LDA #$00                    ; ADC3
    STA $0579                   ; ADC5
    LDA #$06                    ; ADC8
    STA $057B                   ; ADCA
    JSR DrawCellsType5          ; ADCD
    LDA #$06                    ; ADD0
    STA $0579                   ; ADD2
    LDA #$0A                    ; ADD5
    STA $057B                   ; ADD7
    JSR DrawCellsType5          ; ADDA
    JSR DrawCellsType6          ; ADDD
    JSR DrawCellsType7          ; ADE0
    LDA #$60                    ; ADE3
    STA $0572                   ; ADE5
    LDA #$98                    ; ADE8
    STA $0C06                   ; ADEA
    LDA #$D8                    ; ADED
    STA $0C08                   ; ADEF
    LDA #$00                    ; ADF2
    STA $0C09                   ; ADF4
    STA $0C07                   ; ADF7
    STA $0C03                   ; ADFA
    JSR SpawnType5Slots9to13    ; ADFD
    LDA #$30                    ; AE00
    JSR SetStateMajor           ; AE02
    RTS                         ; AE05
SetUpLevelCells1:
; level table entry 1, as SetUpLevelCells0 with other counts
    LDA #$1B                    ; AE06
    STA $0614                   ; AE08
    JSR DrawCellsType1          ; AE0B
    JSR MarkCellsType1          ; AE0E
    LDA #$06                    ; AE11
    STA $0614                   ; AE13
    JSR DrawCellsType2          ; AE16
    JSR MarkCellsType2          ; AE19
    LDA #$15                    ; AE1C
    STA $0614                   ; AE1E
    JSR MarkCellsType4          ; AE21
    JSR DrawCellsType4          ; AE24
    LDA #$0A                    ; AE27
    STA $0614                   ; AE29
    JSR MarkCellsType5          ; AE2C
    LDA #$06                    ; AE2F
    STA $0614                   ; AE31
    JSR MarkCellsType6          ; AE34
    LDA #$04                    ; AE37
    STA $0614                   ; AE39
    JSR MarkCellsType7          ; AE3C
    LDA #$15                    ; AE3F
    STA $05E7                   ; AE41
    LDA #$06                    ; AE44
    STA $0617                   ; AE46
    LDA #$0A                    ; AE49
    STA $0618                   ; AE4B
    LDA #$06                    ; AE4E
    STA $0615                   ; AE50
    LDA #$04                    ; AE53
    STA $0616                   ; AE55
    LDA #$00                    ; AE58
    STA $0579                   ; AE5A
    LDA #$06                    ; AE5D
    STA $057B                   ; AE5F
    JSR DrawCellsType5          ; AE62
    LDA #$06                    ; AE65
    STA $0579                   ; AE67
    LDA #$0A                    ; AE6A
    STA $057B                   ; AE6C
    JSR DrawCellsType5          ; AE6F
    JSR DrawCellsType6          ; AE72
    JSR DrawCellsType7          ; AE75
    LDA #$61                    ; AE78
    STA $0572                   ; AE7A
    LDA #$98                    ; AE7D
    STA $0C06                   ; AE7F
    LDA #$E8                    ; AE82
    STA $0C08                   ; AE84
    LDA #$00                    ; AE87
    STA $0C09                   ; AE89
    STA $0C07                   ; AE8C
    STA $0C03                   ; AE8F
    JSR SpawnType5Slots9to13    ; AE92
    LDA #$30                    ; AE95
    JSR SetStateMajor           ; AE97
    RTS                         ; AE9A
SetUpLevelCells2:
; level table entry 2
    LDA #$21                    ; AE9B
    STA $0614                   ; AE9D
    JSR DrawCellsType1          ; AEA0
    JSR MarkCellsType1          ; AEA3
    LDA #$0A                    ; AEA6
    STA $0614                   ; AEA8
    JSR DrawCellsType2          ; AEAB
    JSR MarkCellsType2          ; AEAE
    LDA #$04                    ; AEB1
    STA $0614                   ; AEB3
    JSR DrawCellsType3          ; AEB6
    JSR MarkCellsType3          ; AEB9
    LDA #$0D                    ; AEBC
    STA $0614                   ; AEBE
    JSR MarkCellsType4          ; AEC1
    JSR DrawCellsType4          ; AEC4
    LDA #$0A                    ; AEC7
    STA $0614                   ; AEC9
    JSR MarkCellsType5          ; AECC
    LDA #$05                    ; AECF
    STA $0614                   ; AED1
    JSR MarkCellsType6          ; AED4
    LDA #$03                    ; AED7
    STA $0614                   ; AED9
    JSR MarkCellsType7          ; AEDC
    LDA #$04                    ; AEDF
    STA $0614                   ; AEE1
    JSR MarkCellsType8          ; AEE4
    JSR DrawCellsType8          ; AEE7
    LDA #$0D                    ; AEEA
    STA $05E7                   ; AEEC
    LDA #$06                    ; AEEF
    STA $0617                   ; AEF1
    LDA #$0A                    ; AEF4
    STA $0618                   ; AEF6
    LDA #$05                    ; AEF9
    STA $0615                   ; AEFB
    LDA #$03                    ; AEFE
    STA $0616                   ; AF00
    LDA #$00                    ; AF03
    STA $0579                   ; AF05
    LDA #$06                    ; AF08
    STA $057B                   ; AF0A
    JSR DrawCellsType5          ; AF0D
    LDA #$06                    ; AF10
    STA $0579                   ; AF12
    LDA #$0A                    ; AF15
    STA $057B                   ; AF17
    JSR DrawCellsType5          ; AF1A
    JSR DrawCellsType6          ; AF1D
    JSR DrawCellsType7          ; AF20
    LDA #$62                    ; AF23
    STA $0572                   ; AF25
    LDA #$A8                    ; AF28
    STA $0C06                   ; AF2A
    LDA #$18                    ; AF2D
    STA $0C08                   ; AF2F
    LDA #$00                    ; AF32
    STA $0C09                   ; AF34
    STA $0C07                   ; AF37
    STA $0C03                   ; AF3A
    JSR SpawnType5Slots9to13    ; AF3D
    LDA #$5D                    ; AF40
    STA $061B                   ; AF42
    LDA #$98                    ; AF45
    STA $0C06                   ; AF47
    LDA #$A8                    ; AF4A
    STA $0C08                   ; AF4C
    LDA #$00                    ; AF4F
    STA $0C09                   ; AF51
    STA $0C07                   ; AF54
    STA $0C03                   ; AF57
    JSR SpawnType12Slots9to13   ; AF5A
    LDA #$30                    ; AF5D
    JSR SetStateMajor           ; AF5F
    RTS                         ; AF62
SetUpLevelCells3:
; level table entry 3
    LDA #$07                    ; AF63
    STA $0614                   ; AF65
    JSR DrawCellsType1          ; AF68
    JSR MarkCellsType1          ; AF6B
    LDA #$0B                    ; AF6E
    STA $0614                   ; AF70
    JSR DrawCellsType2          ; AF73
    JSR MarkCellsType2          ; AF76
    LDA #$19                    ; AF79
    STA $0614                   ; AF7B
    JSR DrawCellsType3          ; AF7E
    JSR MarkCellsType3          ; AF81
    LDA #$15                    ; AF84
    STA $0614                   ; AF86
    JSR MarkCellsType4          ; AF89
    JSR DrawCellsType4          ; AF8C
    LDA #$0B                    ; AF8F
    STA $0614                   ; AF91
    JSR MarkCellsType5          ; AF94
    LDA #$06                    ; AF97
    STA $0614                   ; AF99
    JSR MarkCellsType6          ; AF9C
    LDA #$06                    ; AF9F
    STA $0614                   ; AFA1
    JSR MarkCellsType7          ; AFA4
    LDA #$05                    ; AFA7
    STA $0614                   ; AFA9
    JSR MarkCellsType8          ; AFAC
    JSR DrawCellsType8          ; AFAF
    LDA #$15                    ; AFB2
    STA $05E7                   ; AFB4
    LDA #$06                    ; AFB7
    STA $0617                   ; AFB9
    LDA #$0B                    ; AFBC
    STA $0618                   ; AFBE
    LDA #$06                    ; AFC1
    STA $0615                   ; AFC3
    LDA #$06                    ; AFC6
    STA $0616                   ; AFC8
    LDA #$00                    ; AFCB
    STA $0579                   ; AFCD
    LDA #$06                    ; AFD0
    STA $057B                   ; AFD2
    JSR DrawCellsType5          ; AFD5
    LDA #$06                    ; AFD8
    STA $0579                   ; AFDA
    LDA #$0B                    ; AFDD
    STA $057B                   ; AFDF
    JSR DrawCellsType5          ; AFE2
    JSR DrawCellsType6          ; AFE5
    JSR DrawCellsType7          ; AFE8
    LDA #$53                    ; AFEB
    STA $0572                   ; AFED
    LDA #$88                    ; AFF0
    STA $0C06                   ; AFF2
    LDA #$E8                    ; AFF5
    STA $0C08                   ; AFF7
    LDA #$00                    ; AFFA
    STA $0C09                   ; AFFC
    STA $0C07                   ; AFFF
    STA $0C03                   ; B002
    JSR SpawnType5Slots9to13    ; B005
    LDA #$73                    ; B008
    STA $061B                   ; B00A
    LDA #$B8                    ; B00D
    STA $0C06                   ; B00F
    LDA #$48                    ; B012
    STA $0C08                   ; B014
    LDA #$00                    ; B017
    STA $0C09                   ; B019
    STA $0C07                   ; B01C
    STA $0C03                   ; B01F
    JSR SpawnType12Slots9to13   ; B022
    LDA #$48                    ; B025
    STA $0C06                   ; B027
    LDA #$A8                    ; B02A
    STA $0C08                   ; B02C
    LDA #$00                    ; B02F
    STA $0C09                   ; B031
    STA $0C07                   ; B034
    STA $0C03                   ; B037
    JSR SpawnType14Slots2to8    ; B03A
    LDA #$30                    ; B03D
    JSR SetStateMajor           ; B03F
    RTS                         ; B042
SetUpLevelCells4:
; level table entry 4
    LDA #$10                    ; B043
    STA $0614                   ; B045
    JSR DrawCellsType1          ; B048
    JSR MarkCellsType1          ; B04B
    LDA #$15                    ; B04E
    STA $0614                   ; B050
    JSR DrawCellsType2          ; B053
    JSR MarkCellsType2          ; B056
    LDA #$0B                    ; B059
    STA $0614                   ; B05B
    JSR DrawCellsType3          ; B05E
    JSR MarkCellsType3          ; B061
    LDA #$11                    ; B064
    STA $0614                   ; B066
    JSR MarkCellsType4          ; B069
    JSR DrawCellsType4          ; B06C
    LDA #$0B                    ; B06F
    STA $0614                   ; B071
    JSR MarkCellsType5          ; B074
    LDA #$06                    ; B077
    STA $0614                   ; B079
    JSR MarkCellsType6          ; B07C
    LDA #$05                    ; B07F
    STA $0614                   ; B081
    JSR MarkCellsType7          ; B084
    LDA #$03                    ; B087
    STA $0614                   ; B089
    JSR MarkCellsType8          ; B08C
    JSR DrawCellsType8          ; B08F
    LDA #$15                    ; B092
    STA $05E7                   ; B094
    LDA #$06                    ; B097
    STA $0617                   ; B099
    LDA #$0B                    ; B09C
    STA $0618                   ; B09E
    LDA #$06                    ; B0A1
    STA $0615                   ; B0A3
    LDA #$05                    ; B0A6
    STA $0616                   ; B0A8
    LDA #$00                    ; B0AB
    STA $0579                   ; B0AD
    LDA #$06                    ; B0B0
    STA $057B                   ; B0B2
    JSR DrawCellsType5          ; B0B5
    LDA #$06                    ; B0B8
    STA $0579                   ; B0BA
    LDA #$0B                    ; B0BD
    STA $057B                   ; B0BF
    JSR DrawCellsType5          ; B0C2
    JSR DrawCellsType6          ; B0C5
    JSR DrawCellsType7          ; B0C8
    LDA #$70                    ; B0CB
    STA $0572                   ; B0CD
    LDA #$B8                    ; B0D0
    STA $0C06                   ; B0D2
    LDA #$18                    ; B0D5
    STA $0C08                   ; B0D7
    LDA #$00                    ; B0DA
    STA $0C09                   ; B0DC
    STA $0C07                   ; B0DF
    STA $0C03                   ; B0E2
    JSR SpawnType5Slots9to13    ; B0E5
    LDA #$6C                    ; B0E8
    STA $061B                   ; B0EA
    LDA #$A8                    ; B0ED
    STA $0C06                   ; B0EF
    LDA #$B8                    ; B0F2
    STA $0C08                   ; B0F4
    LDA #$00                    ; B0F7
    STA $0C09                   ; B0F9
    STA $0C07                   ; B0FC
    STA $0C03                   ; B0FF
    JSR SpawnType12Slots9to13   ; B102
    LDA #$30                    ; B105
    JSR SetStateMajor           ; B107
    RTS                         ; B10A
B1ED_B10B:
    RTS                         ; B10B
StateMajor3:
    LDA $05DC                   ; B10C
    CMP #$02                    ; B10F
    BEQ B1ED_B10B               ; B111
    JSR CountDownClock          ; B113
    INC $0588                   ; B116
    LDA $0588                   ; B119
    CMP #$10                    ; B11C
    BEQ B1ED_B198               ; B11E
    CMP #$20                    ; B120
    BEQ B1ED_B160               ; B122
    CMP #$30                    ; B124
    BEQ B1ED_B183               ; B126
    CMP #$40                    ; B128
    BEQ B1ED_B137               ; B12A
    LDA $061E                   ; B12C
    CMP #$00                    ; B12F
    BEQ B1ED_B10B               ; B131
    JSR HandlePause             ; B133
    RTS                         ; B136
B1ED_B137:
    LDA $0587                   ; B137
    CMP #$00                    ; B13A
    BEQ B1ED_B14F               ; B13C
    LDA #$00                    ; B13E
    STA $0587                   ; B140
    STA $0588                   ; B143
    JSR DrawType5CellsFirstGroup; B146
    LDA #$00                    ; B149
    STA $0587                   ; B14B
    RTS                         ; B14E
B1ED_B14F:
    LDA #$01                    ; B14F
    STA $0587                   ; B151
    STA $0588                   ; B154
    JSR DrawType5CellsFirstGroup; B157
    LDA #$01                    ; B15A
    STA $0587                   ; B15C
    RTS                         ; B15F
B1ED_B160:
    LDA $0587                   ; B160
    CMP #$00                    ; B163
    BEQ B1ED_B175               ; B165
    LDA #$00                    ; B167
    STA $0587                   ; B169
    JSR DrawType5CellsSecondGroup; B16C
    LDA #$01                    ; B16F
    STA $0587                   ; B171
    RTS                         ; B174
B1ED_B175:
    LDA #$01                    ; B175
    STA $0587                   ; B177
    JSR DrawType5CellsSecondGroup; B17A
    LDA #$00                    ; B17D
    STA $0587                   ; B17F
    RTS                         ; B182
B1ED_B183:
    LDA $0587                   ; B183
    CMP #$00                    ; B186
    BEQ B1ED_B19C               ; B188
    LDA #$00                    ; B18A
    STA $0587                   ; B18C
    JSR DrawCellsType6          ; B18F
    LDA #$01                    ; B192
    STA $0587                   ; B194
    RTS                         ; B197
B1ED_B198:
    JSR FlipType7Cells          ; B198
    RTS                         ; B19B
B1ED_B19C:
    LDA #$01                    ; B19C
    STA $0587                   ; B19E
    JSR DrawCellsType6          ; B1A1
    LDA #$00                    ; B1A4
    STA $0587                   ; B1A6
    RTS                         ; B1A9
    .byte $20,$D1,$B1,$60
FlipType7Cells:
; DrawCellsType7 with the block choice $0587 flipped (StateMajor3, every 16 frames)
    LDA $0587                   ; B1AE
    CMP #$00                    ; B1B1
    BEQ B1ED_B1C3               ; B1B3
    LDA #$00                    ; B1B5
    STA $0587                   ; B1B7
    JSR DrawCellsType7          ; B1BA
    LDA #$01                    ; B1BD
    STA $0587                   ; B1BF
    RTS                         ; B1C2
B1ED_B1C3:
    LDA #$01                    ; B1C3
    STA $0587                   ; B1C5
    JSR DrawCellsType7          ; B1C8
    LDA #$00                    ; B1CB
    STA $0587                   ; B1CD
    RTS                         ; B1D0
    .byte $AD,$87,$05,$C9,$00,$F0,$0E,$A9,$00,$8D,$87,$05,$20,$34,$D7,$A9
    .byte $01,$8D,$87,$05,$60,$A9,$01,$8D,$87,$05,$20,$34,$D7,$A9,$00,$8D
    .byte $87,$05,$60
StateMajor5:
    JSR ClearAllObjects         ; B1F4
    LDA #$10                    ; B1F7
    JSR SetStateMajor           ; B1F9
    RTS                         ; B1FC
SpawnPlayer:
; record at $0C02 (hit class 1), SpawnObjectSlots0to1
    LDA #$00                    ; B1FD
    STA $0C03                   ; B1FF
    STA $0C04                   ; B202
    STA $0C05                   ; B205
    STA $0C0D                   ; B208
    STA $0C11                   ; B20B
    STA $0C0B                   ; B20E
    LDA #$01                    ; B211
    STA $0C0A                   ; B213
    LDA #$FF                    ; B216
    STA $0C0C                   ; B218
    LDA #$0A                    ; B21B
    STA $0C0E                   ; B21D
    LDA #$08                    ; B220
    STA $0C0F                   ; B222
    LDA #$08                    ; B225
    STA $0C10                   ; B227
    LDA #$02                    ; B22A
    STA $04                     ; B22C
    LDA #$0C                    ; B22E
    STA $05                     ; B230
    JSR EmptyHook               ; B232
    JSR SpawnObjectSlots0to1    ; B235
    RTS                         ; B238
DrawCellsType1:
; for each position of the level's table ($CC73 by $05E5): the block at $0980 (QueueCellBlockAndWait)
    LDA $05E5                   ; B239
    ASL A                       ; B23C
    TAY                         ; B23D
    LDA LCC73,Y                 ; B23E
    STA $00                     ; B241
    LDA LCC73+1,Y               ; B243
    STA $01                     ; B246
    LDA $0579                   ; B248
    ASL A                       ; B24B
    TAY                         ; B24C
    LDA ($00),Y                 ; B24D
    SEC                         ; B24F
    SBC #$08                    ; B250
    STA $057D                   ; B252
    INY                         ; B255
    LDA ($00),Y                 ; B256
    SEC                         ; B258
    SBC #$08                    ; B259
    STA $057C                   ; B25B
    LDA #$09                    ; B25E
    STA $05                     ; B260
    LDA #$80                    ; B262
    STA $04                     ; B264
    JSR QueueCellBlockAndWait   ; B266
    INC $0579                   ; B269
    LDA $0579                   ; B26C
    CMP $0614                   ; B26F
    BNE DrawCellsType1          ; B272
    RTS                         ; B274
MarkCellsType1:
; same positions: MarkCellAtPosition with type 1
    LDA #$00                    ; B275
    STA $0579                   ; B277
    LDA #$FF                    ; B27A
    STA $057B                   ; B27C
B1ED_B27F:
    LDA #$01                    ; B27F
    STA $0584                   ; B281
    LDA $05E5                   ; B284
    ASL A                       ; B287
    TAY                         ; B288
    LDA LCC73,Y                 ; B289
    STA $00                     ; B28C
    LDA LCC73+1,Y               ; B28E
    STA $01                     ; B291
    LDA $0579                   ; B293
    ASL A                       ; B296
    TAY                         ; B297
    LDA ($00),Y                 ; B298
    STA $057D                   ; B29A
    INY                         ; B29D
    LDA ($00),Y                 ; B29E
    STA $057C                   ; B2A0
    JSR MarkCellAtPosition      ; B2A3
    LDA $0579                   ; B2A6
    CMP $0614                   ; B2A9
    BNE B1ED_B27F               ; B2AC
    RTS                         ; B2AE
B1ED_B2AF:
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
    STA $0579                   ; B3C9
B1ED_B3CC:
    LDA $05E5                   ; B3CC
    ASL A                       ; B3CF
    TAY                         ; B3D0
    LDA LCD69,Y                 ; B3D1
    STA $00                     ; B3D4
    LDA LCD69+1,Y               ; B3D6
    STA $01                     ; B3D9
    LDA $0579                   ; B3DB
    ASL A                       ; B3DE
    TAY                         ; B3DF
    LDA ($00),Y                 ; B3E0
    SEC                         ; B3E2
    SBC #$08                    ; B3E3
    STA $057D                   ; B3E5
    INY                         ; B3E8
    LDA ($00),Y                 ; B3E9
    SEC                         ; B3EB
    SBC #$08                    ; B3EC
    STA $057C                   ; B3EE
    LDA #$09                    ; B3F1
    STA $05                     ; B3F3
    LDA #$00                    ; B3F5
    STA $04                     ; B3F7
    JSR QueueCellBlockAndWait   ; B3F9
    INC $0579                   ; B3FC
    LDA $0579                   ; B3FF
    CMP $0614                   ; B402
    BNE B1ED_B3CC               ; B405
    RTS                         ; B407
MarkCellsType3:
; table $CD69: type 3
    LDA #$00                    ; B408
    STA $0579                   ; B40A
    LDA #$FF                    ; B40D
    STA $057B                   ; B40F
B1ED_B412:
    LDA #$03                    ; B412
    STA $0584                   ; B414
    LDA $05E5                   ; B417
    ASL A                       ; B41A
    TAY                         ; B41B
    LDA LCD69,Y                 ; B41C
    STA $00                     ; B41F
    LDA LCD69+1,Y               ; B421
    STA $01                     ; B424
    LDA $0579                   ; B426
    ASL A                       ; B429
    TAY                         ; B42A
    LDA ($00),Y                 ; B42B
    STA $057D                   ; B42D
    INY                         ; B430
    LDA ($00),Y                 ; B431
    STA $057C                   ; B433
    JSR MarkCellAtPosition      ; B436
    LDA $0579                   ; B439
    CMP $0614                   ; B43C
    BNE B1ED_B412               ; B43F
    RTS                         ; B441
MarkCellAtPosition:
; searches the cell coordinate tables from $057B+1 for X/Y $057C/$057D and stores type $0584 there (StoreCellType)
    INC $057B                   ; B442
    LDA $057B                   ; B445
    CMP #$7E                    ; B448
    BCS B1ED_B465               ; B44A
    LDA $057B                   ; B44C
    ASL A                       ; B44F
    TAY                         ; B450
    LDA B1ED_B2B0,Y             ; B451
    CMP $057C                   ; B454
    BNE MarkCellAtPosition      ; B457
    LDA B1ED_B2AF,Y             ; B459
    CMP $057D                   ; B45C
    BNE MarkCellAtPosition      ; B45F
    JSR StoreCellType           ; B461
    RTS                         ; B464
B1ED_B465:
    LDA $057B                   ; B465
    SEC                         ; B468
    SBC #$7E                    ; B469
    STA $0583                   ; B46B
    LDA $0583                   ; B46E
    ASL A                       ; B471
    TAY                         ; B472
    LDA B1ED_B3AC,Y             ; B473
    CMP $057C                   ; B476
    BNE MarkCellAtPosition      ; B479
    LDA B1ED_B3AB,Y             ; B47B
    CMP $057D                   ; B47E
    BNE MarkCellAtPosition      ; B481
    JSR StoreCellType           ; B483
    RTS                         ; B486
StoreCellType:
; $066D[$057B] = $0584; next position ($0579 + 1)
    LDY $057B                   ; B487
    LDA $0584                   ; B48A
    STA $066D,Y                 ; B48D
    LDA #$00                    ; B490
    STA $057B                   ; B492
    INC $0579                   ; B495
    RTS                         ; B498
DrawCellsType2:
; table $CF91: the mowed block at $0908
    LDA #$00                    ; B499
    STA $0579                   ; B49B
B1ED_B49E:
    LDA $05E5                   ; B49E
    ASL A                       ; B4A1
    TAY                         ; B4A2
    LDA LCF91,Y                 ; B4A3
    STA $00                     ; B4A6
    LDA LCF91+1,Y               ; B4A8
    STA $01                     ; B4AB
    LDA $0579                   ; B4AD
    ASL A                       ; B4B0
    TAY                         ; B4B1
    LDA ($00),Y                 ; B4B2
    SEC                         ; B4B4
    SBC #$08                    ; B4B5
    STA $057D                   ; B4B7
    INY                         ; B4BA
    LDA ($00),Y                 ; B4BB
    SEC                         ; B4BD
    SBC #$08                    ; B4BE
    STA $057C                   ; B4C0
    LDA #$09                    ; B4C3
    STA $05                     ; B4C5
    LDA #$08                    ; B4C7
    STA $04                     ; B4C9
    JSR QueueCellBlockAndWait   ; B4CB
    INC $0579                   ; B4CE
    LDA $0579                   ; B4D1
    CMP $0614                   ; B4D4
    BNE B1ED_B49E               ; B4D7
    RTS                         ; B4D9
MarkCellsType2:
; table $CF91: type 2 (mowed)
    LDA #$00                    ; B4DA
    STA $0579                   ; B4DC
    LDA #$FF                    ; B4DF
    STA $057B                   ; B4E1
B1ED_B4E4:
    LDA #$02                    ; B4E4
    STA $0584                   ; B4E6
    LDA $05E5                   ; B4E9
    ASL A                       ; B4EC
    TAY                         ; B4ED
    LDA LCF91,Y                 ; B4EE
    STA $00                     ; B4F1
    LDA LCF91+1,Y               ; B4F3
    STA $01                     ; B4F6
    LDA $0579                   ; B4F8
    ASL A                       ; B4FB
    TAY                         ; B4FC
    LDA ($00),Y                 ; B4FD
    STA $057D                   ; B4FF
    INY                         ; B502
    LDA ($00),Y                 ; B503
    STA $057C                   ; B505
    JSR MarkCellAtPosition      ; B508
    LDA $0579                   ; B50B
    CMP $0614                   ; B50E
    BNE B1ED_B4E4               ; B511
    RTS                         ; B513
DrawCellsType4:
; table $CDCF: the block at $098C
    LDA #$00                    ; B514
    STA $0579                   ; B516
B1ED_B519:
    LDA $05E5                   ; B519
    ASL A                       ; B51C
    TAY                         ; B51D
    LDA LCDCF,Y                 ; B51E
    STA $00                     ; B521
    LDA LCDCF+1,Y               ; B523
    STA $01                     ; B526
    LDA $0579                   ; B528
    ASL A                       ; B52B
    TAY                         ; B52C
    LDA ($00),Y                 ; B52D
    SEC                         ; B52F
    SBC #$08                    ; B530
    STA $057D                   ; B532
    INY                         ; B535
    LDA ($00),Y                 ; B536
    SEC                         ; B538
    SBC #$08                    ; B539
    STA $057C                   ; B53B
    LDA #$09                    ; B53E
    STA $05                     ; B540
    LDA #$8C                    ; B542
    STA $04                     ; B544
    JSR QueueCellBlockAndWait   ; B546
    INC $0579                   ; B549
    LDA $0579                   ; B54C
    CMP $0614                   ; B54F
    BNE B1ED_B519               ; B552
    RTS                         ; B554
MarkCellsType4:
; table $CDCF: type 4, positions also kept in $05FE/$05E8
    LDA #$00                    ; B555
    STA $0579                   ; B557
    LDA #$FF                    ; B55A
    STA $057B                   ; B55C
B1ED_B55F:
    LDA #$04                    ; B55F
    STA $0584                   ; B561
    LDA $05E5                   ; B564
    ASL A                       ; B567
    TAY                         ; B568
    LDA LCDCF,Y                 ; B569
    STA $00                     ; B56C
    LDA LCDCF+1,Y               ; B56E
    STA $01                     ; B571
    LDA $0579                   ; B573
    ASL A                       ; B576
    TAY                         ; B577
    LDA ($00),Y                 ; B578
    LDY $0579                   ; B57A
    STA $05FE,Y                 ; B57D
    STA $057D                   ; B580
    LDA $0579                   ; B583
    ASL A                       ; B586
    TAY                         ; B587
    INY                         ; B588
    LDA ($00),Y                 ; B589
    LDY $0579                   ; B58B
    STA $05E8,Y                 ; B58E
    STA $057C                   ; B591
    JSR MarkCellAtPosition      ; B594
    LDA $0579                   ; B597
    CMP $0614                   ; B59A
    BNE B1ED_B55F               ; B59D
    RTS                         ; B59F
DrawType5CellsFirstGroup:
; DrawCellsType5 for entries 0 to $0617
    LDA #$00                    ; B5A0
    STA $0579                   ; B5A2
    LDA $0617                   ; B5A5
    STA $057B                   ; B5A8
    JSR DrawCellsType5          ; B5AB
    RTS                         ; B5AE
DrawType5CellsSecondGroup:
; DrawCellsType5 for entries $0617 to $0618
    LDA $0617                   ; B5AF
    STA $0579                   ; B5B2
    LDA $0618                   ; B5B5
    STA $057B                   ; B5B8
    JSR DrawCellsType5          ; B5BB
    RTS                         ; B5BE
B1ED_B5BF:
    INC $0579                   ; B5BF
    LDA $0579                   ; B5C2
    CMP $057B                   ; B5C5
    BNE DrawCellsType5          ; B5C8
    RTS                         ; B5CA
DrawCellsType5:
; table $CE83: block $0984 or $0988 ($0587), skipped where CheckCellAtPosition sets $0589
    LDA $05E5                   ; B5CB
    ASL A                       ; B5CE
    TAY                         ; B5CF
    LDA LCE83,Y                 ; B5D0
    STA $00                     ; B5D3
    LDA LCE83+1,Y               ; B5D5
    STA $01                     ; B5D8
    LDA $0579                   ; B5DA
    ASL A                       ; B5DD
    TAY                         ; B5DE
    LDA ($00),Y                 ; B5DF
    STA $057D                   ; B5E1
    INY                         ; B5E4
    LDA ($00),Y                 ; B5E5
    STA $057C                   ; B5E7
    JSR CheckCellAtPosition     ; B5EA
    LDA $0589                   ; B5ED
    CMP #$00                    ; B5F0
    BNE B1ED_B5BF               ; B5F2
    LDA #$09                    ; B5F4
    STA $05                     ; B5F6
    LDA #$84                    ; B5F8
    STA $04                     ; B5FA
    LDA $0587                   ; B5FC
    CMP #$01                    ; B5FF
    BEQ B1ED_B60B               ; B601
    LDA #$09                    ; B603
    STA $05                     ; B605
    LDA #$88                    ; B607
    STA $04                     ; B609
B1ED_B60B:
    JSR QueueCellBlock          ; B60B
    INC $0579                   ; B60E
    LDA $0579                   ; B611
    CMP $057B                   ; B614
    BNE DrawCellsType5          ; B617
    RTS                         ; B619
MarkCellsType5:
; table $CE83: type 5
    LDA #$00                    ; B61A
    STA $0579                   ; B61C
    LDA #$FF                    ; B61F
    STA $057B                   ; B621
B1ED_B624:
    LDA #$05                    ; B624
    STA $0584                   ; B626
    LDA $05E5                   ; B629
    ASL A                       ; B62C
    TAY                         ; B62D
    LDA LCE83,Y                 ; B62E
    STA $00                     ; B631
    LDA LCE83+1,Y               ; B633
    STA $01                     ; B636
    LDA $0579                   ; B638
    ASL A                       ; B63B
    TAY                         ; B63C
    LDA ($00),Y                 ; B63D
    STA $057D                   ; B63F
    INY                         ; B642
    LDA ($00),Y                 ; B643
    STA $057C                   ; B645
    JSR MarkCellAtPosition      ; B648
    LDA $0579                   ; B64B
    CMP $0614                   ; B64E
    BNE B1ED_B624               ; B651
    RTS                         ; B653
B1ED_B654:
    INC $0579                   ; B654
    LDA $0579                   ; B657
    CMP $057B                   ; B65A
    BNE B1ED_B66B               ; B65D
    RTS                         ; B65F
DrawCellsType6:
; table $CEF5: block $0A04 or $0A08
    LDA #$00                    ; B660
    STA $0579                   ; B662
    LDA $0615                   ; B665
    STA $057B                   ; B668
B1ED_B66B:
    LDA $05E5                   ; B66B
    ASL A                       ; B66E
    TAY                         ; B66F
    LDA LCEF5,Y                 ; B670
    STA $00                     ; B673
    LDA LCEF5+1,Y               ; B675
    STA $01                     ; B678
    LDA $0579                   ; B67A
    ASL A                       ; B67D
    TAY                         ; B67E
    LDA ($00),Y                 ; B67F
    STA $057D                   ; B681
    INY                         ; B684
    LDA ($00),Y                 ; B685
    STA $057C                   ; B687
    JSR CheckCellAtPosition     ; B68A
    LDA $0589                   ; B68D
    CMP #$00                    ; B690
    BNE B1ED_B654               ; B692
    LDA #$0A                    ; B694
    STA $05                     ; B696
    LDA #$04                    ; B698
    STA $04                     ; B69A
    LDA $0587                   ; B69C
    CMP #$01                    ; B69F
    BEQ B1ED_B6AB               ; B6A1
    LDA #$0A                    ; B6A3
    STA $05                     ; B6A5
    LDA #$08                    ; B6A7
    STA $04                     ; B6A9
B1ED_B6AB:
    JSR QueueCellBlock          ; B6AB
    INC $0579                   ; B6AE
    LDA $0579                   ; B6B1
    CMP $057B                   ; B6B4
    BNE B1ED_B66B               ; B6B7
    RTS                         ; B6B9
MarkCellsType6:
; table $CEF5: type 6
    LDA #$00                    ; B6BA
    STA $0579                   ; B6BC
    LDA #$FF                    ; B6BF
    STA $057B                   ; B6C1
B1ED_B6C4:
    LDA #$06                    ; B6C4
    STA $0584                   ; B6C6
    LDA $05E5                   ; B6C9
    ASL A                       ; B6CC
    TAY                         ; B6CD
    LDA LCEF5,Y                 ; B6CE
    STA $00                     ; B6D1
    LDA LCEF5+1,Y               ; B6D3
    STA $01                     ; B6D6
    LDA $0579                   ; B6D8
    ASL A                       ; B6DB
    TAY                         ; B6DC
    LDA ($00),Y                 ; B6DD
    STA $057D                   ; B6DF
    INY                         ; B6E2
    LDA ($00),Y                 ; B6E3
    STA $057C                   ; B6E5
    JSR MarkCellAtPosition      ; B6E8
    LDA $0579                   ; B6EB
    CMP $0614                   ; B6EE
    BNE B1ED_B6C4               ; B6F1
    RTS                         ; B6F3
B1ED_B6F4:
    INC $0579                   ; B6F4
    LDA $0579                   ; B6F7
    CMP $057B                   ; B6FA
    BNE B1ED_B70B               ; B6FD
    RTS                         ; B6FF
DrawCellsType7:
; table $CF37: block $0A84 or $0A88
    LDA #$00                    ; B700
    STA $0579                   ; B702
    LDA $0616                   ; B705
    STA $057B                   ; B708
B1ED_B70B:
    LDA $05E5                   ; B70B
    ASL A                       ; B70E
    TAY                         ; B70F
    LDA LCF37,Y                 ; B710
    STA $00                     ; B713
    LDA LCF37+1,Y               ; B715
    STA $01                     ; B718
    LDA $0579                   ; B71A
    ASL A                       ; B71D
    TAY                         ; B71E
    LDA ($00),Y                 ; B71F
    STA $057D                   ; B721
    INY                         ; B724
    LDA ($00),Y                 ; B725
    STA $057C                   ; B727
    JSR CheckCellAtPosition     ; B72A
    LDA $0589                   ; B72D
    CMP #$00                    ; B730
    BNE B1ED_B6F4               ; B732
    LDA #$0A                    ; B734
    STA $05                     ; B736
    LDA #$84                    ; B738
    STA $04                     ; B73A
    LDA $0587                   ; B73C
    CMP #$01                    ; B73F
    BEQ B1ED_B74B               ; B741
    LDA #$0A                    ; B743
    STA $05                     ; B745
    LDA #$88                    ; B747
    STA $04                     ; B749
B1ED_B74B:
    JSR QueueCellBlock          ; B74B
    INC $0579                   ; B74E
    LDA $0579                   ; B751
    CMP $057B                   ; B754
    BNE B1ED_B70B               ; B757
    RTS                         ; B759
MarkCellsType7:
; table $CF37: type 7
    LDA #$00                    ; B75A
    STA $0579                   ; B75C
    LDA #$FF                    ; B75F
    STA $057B                   ; B761
B1ED_B764:
    LDA #$07                    ; B764
    STA $0584                   ; B766
    LDA $05E5                   ; B769
    ASL A                       ; B76C
    TAY                         ; B76D
    LDA LCF37,Y                 ; B76E
    STA $00                     ; B771
    LDA LCF37+1,Y               ; B773
    STA $01                     ; B776
    LDA $0579                   ; B778
    ASL A                       ; B77B
    TAY                         ; B77C
    LDA ($00),Y                 ; B77D
    STA $057D                   ; B77F
    INY                         ; B782
    LDA ($00),Y                 ; B783
    STA $057C                   ; B785
    JSR MarkCellAtPosition      ; B788
    LDA $0579                   ; B78B
    CMP $0614                   ; B78E
    BNE B1ED_B764               ; B791
    RTS                         ; B793
QueueCellBlockAndWait:
; 2x2 block from screen offset ($04) at pixel ($057D,$057C) through QueueScreenBlockX2, then one WaitNMI
    LDA $057D                   ; B794
    LSR A                       ; B797
    LSR A                       ; B798
    LSR A                       ; B799
    LSR A                       ; B79A
    LSR A                       ; B79B
    STA $03                     ; B79C
    LDA $057D                   ; B79E
    LSR A                       ; B7A1
    AND #$0F                    ; B7A2
    ASL A                       ; B7A4
    ASL A                       ; B7A5
    ASL A                       ; B7A6
    ASL A                       ; B7A7
    STA $057D                   ; B7A8
    LDA $057C                   ; B7AB
    LSR A                       ; B7AE
    LSR A                       ; B7AF
    STA $057C                   ; B7B0
    LDA $057C                   ; B7B3
    CLC                         ; B7B6
    ADC $057D                   ; B7B7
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
    LDA $057D                   ; B7D1
    LSR A                       ; B7D4
    LSR A                       ; B7D5
    LSR A                       ; B7D6
    LSR A                       ; B7D7
    LSR A                       ; B7D8
    STA $03                     ; B7D9
    LDA $057D                   ; B7DB
    LSR A                       ; B7DE
    AND #$0F                    ; B7DF
    ASL A                       ; B7E1
    ASL A                       ; B7E2
    ASL A                       ; B7E3
    ASL A                       ; B7E4
    STA $057D                   ; B7E5
    LDA $057C                   ; B7E8
    LSR A                       ; B7EB
    LSR A                       ; B7EC
    STA $057C                   ; B7ED
    LDA $057C                   ; B7F0
    CLC                         ; B7F3
    ADC $057D                   ; B7F4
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
    STA $0C02                   ; B807
    LDA #$07                    ; B80A
    STA $0C0A                   ; B80C
    JSR SpawnFromRecordSlots2to8; B80F
    RTS                         ; B812
SpawnType13Slots2to8:
; type $0D, hit class 2
    LDA #$0D                    ; B813
    STA $0C02                   ; B815
    LDA #$02                    ; B818
    STA $0C0A                   ; B81A
    JSR SpawnFromRecordSlots2to8; B81D
    RTS                         ; B820
SpawnType1Slots2to8:
; type 1, hit class 2
    LDA #$01                    ; B821
    STA $0C02                   ; B823
    LDA #$02                    ; B826
    STA $0C0A                   ; B828
    JSR SpawnFromRecordSlots2to8; B82B
    RTS                         ; B82E
SpawnType15Slots2to8:
; type $0F, hit class 8
    LDA #$0F                    ; B82F
    STA $0C02                   ; B831
    LDA #$08                    ; B834
    STA $0C0A                   ; B836
    JSR SpawnFromRecordSlots2to8; B839
    RTS                         ; B83C
SpawnType3Slots2to8:
; type 3, hit class 0, $0C03 = 0 (SpawnFromRecordSlots2to8); called by StartLevel0-3
    LDA #$03                    ; B83D
    STA $0C02                   ; B83F
    LDA #$00                    ; B842
    STA $0C0A                   ; B844
    LDA #$00                    ; B847
    STA $0C03                   ; B849
    JSR SpawnFromRecordSlots2to8; B84C
    RTS                         ; B84F
SpawnType5Slots9to13:
; type 5, hit class 4 (SpawnFromRecordSlots9to13)
    LDA #$05                    ; B850
    STA $0C02                   ; B852
    LDA #$04                    ; B855
    STA $0C0A                   ; B857
    LDA #$00                    ; B85A
    STA $0C03                   ; B85C
    JSR SpawnFromRecordSlots9to13; B85F
    RTS                         ; B862
SpawnType12Slots9to13:
; type $0C, hit class 6
    LDA #$0C                    ; B863
    STA $0C02                   ; B865
    LDA #$06                    ; B868
    STA $0C0A                   ; B86A
    LDA #$00                    ; B86D
    STA $0C03                   ; B86F
    JSR SpawnFromRecordSlots9to13; B872
    RTS                         ; B875
SpawnType8Slots9to13:
; type 8, hit class 0 at X $84, Y $78 (SpawnFromRecordSlots9to13); the pause object of SpawnPauseObject
    LDA #$08                    ; B876
    STA $0C02                   ; B878
    LDA #$00                    ; B87B
    STA $0C0A                   ; B87D
    LDA #$00                    ; B880
    STA $0C03                   ; B882
    LDA #$78                    ; B885
    STA $0C06                   ; B887
    LDA #$84                    ; B88A
    STA $0C08                   ; B88C
    LDA #$00                    ; B88F
    STA $0C09                   ; B891
    STA $0C07                   ; B894
    JSR SpawnFromRecordSlots9to13; B897
    RTS                         ; B89A
SpawnType2AheadOfObject:
; type 2, hit class 3, 16 px ahead of object X in direction $0585 (table $A4AC); position also in $05C2/$05C3
    LDA $0585                   ; B89B
    ASL A                       ; B89E
    TAY                         ; B89F
    LDA B1ED_A4AD,Y             ; B8A0
    STA $05C4                   ; B8A3
    LDA B1ED_A4AC,Y             ; B8A6
    STA $05C5                   ; B8A9
    LDA EVTXPosiL,X             ; B8AC
    SEC                         ; B8AF
    SBC $05C4                   ; B8B0
    STA $0C08                   ; B8B3
    STA $05C2                   ; B8B6
    LDA EVTYPosiL,X             ; B8B9
    SEC                         ; B8BC
    SBC $05C5                   ; B8BD
    STA $0C06                   ; B8C0
    STA $05C3                   ; B8C3
    LDA #$00                    ; B8C6
    STA $0C09                   ; B8C8
    STA $0C07                   ; B8CB
    LDA #$00                    ; B8CE
    STA $0C03                   ; B8D0
    LDA #$02                    ; B8D3
    STA $0C02                   ; B8D5
    LDA #$03                    ; B8D8
    STA $0C0A                   ; B8DA
    JSR SpawnFromRecordSlots2to8; B8DD
    RTS                         ; B8E0
SpawnType6Slots2to8:
; type 6, hit class 4 (SpawnFromRecordSlots2to8); code in a data region, called by MowCellBelow and the other MowCell routines
; data region $3DB8E1-$3DB8EE (code): code that decoded code at $D2CC (bank 1ED) branches, falls or calls into; not decoded by disasm.py; bank 1ED is the only bank of the module placed at $A000-$BFFF
    .byte $A9,$06,$8D,$02,$0C,$A9,$04,$8D,$0A,$0C,$20,$36,$B9,$60
SpawnType7Slots2to8:
; type 7, hit class 5
    LDA #$07                    ; B8EF
    STA $0C02                   ; B8F1
    LDA #$05                    ; B8F4
    STA $0C0A                   ; B8F6
    LDA #$00                    ; B8F9
    STA $0C03                   ; B8FB
    JSR SpawnFromRecordSlots2to8; B8FE
    RTS                         ; B901
SpawnType10Slots2to8:
; type $0A, hit class 0
    LDA #$0A                    ; B902
    STA $0C02                   ; B904
    LDA #$00                    ; B907
    STA $0C0A                   ; B909
    LDA #$00                    ; B90C
    STA $0C03                   ; B90E
    JSR SpawnFromRecordSlots2to8; B911
    RTS                         ; B914
SpawnType9:
; type 9, hit class 0, slots 2-8; called on the game-over path
    LDA #$09                    ; B915
    STA $0C02                   ; B917
    LDA #$00                    ; B91A
    STA $0C0A                   ; B91C
    LDA #$00                    ; B91F
    STA $0C03                   ; B921
    JSR SpawnFromRecordSlots2to8; B924
    RTS                         ; B927
SpawnType11Slots2to8:
; type $0B, hit class 4
    LDA #$0B                    ; B928
    STA $0C02                   ; B92A
    LDA #$04                    ; B92D
    STA $0C0A                   ; B92F
    JSR SpawnFromRecordSlots2to8; B932
    RTS                         ; B935
SpawnFromRecordSlots2to8:
; fills the rest of the record at $0C02, SpawnObjectSlots2to8
    LDA #$00                    ; B936
    STA $0C04                   ; B938
    STA $0C05                   ; B93B
    STA $0C0B                   ; B93E
    STA $0C0D                   ; B941
    STA $0C11                   ; B944
    LDA #$FF                    ; B947
    STA $0C0C                   ; B949
    LDA #$0A                    ; B94C
    STA $0C0E                   ; B94E
    LDA #$08                    ; B951
    STA $0C0F                   ; B953
    LDA #$08                    ; B956
    STA $0C10                   ; B958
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
    STA $0C04                   ; B96C
    STA $0C05                   ; B96F
    STA $0C0B                   ; B972
    STA $0C0D                   ; B975
    STA $0C11                   ; B978
    LDA #$FF                    ; B97B
    STA $0C0C                   ; B97D
    LDA #$0A                    ; B980
    STA $0C0E                   ; B982
    LDA #$08                    ; B985
    STA $0C0F                   ; B987
    LDA #$08                    ; B98A
    STA $0C10                   ; B98C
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
    STA $0583                   ; B9A0
B1ED_B9A3:
    INC $0583                   ; B9A3
    LDA $0583                   ; B9A6
    CMP #$7E                    ; B9A9
    BCS B1ED_B9C6               ; B9AB
    LDA $0583                   ; B9AD
    ASL A                       ; B9B0
    TAY                         ; B9B1
    LDA B1ED_B2B0,Y             ; B9B2
    CMP $057C                   ; B9B5
    BNE B1ED_B9A3               ; B9B8
    LDA B1ED_B2AF,Y             ; B9BA
    CMP $057D                   ; B9BD
    BNE B1ED_B9A3               ; B9C0
    JSR CheckCellCovered        ; B9C2
    RTS                         ; B9C5
B1ED_B9C6:
    LDA $0583                   ; B9C6
    SEC                         ; B9C9
    SBC #$7E                    ; B9CA
    STA $058A                   ; B9CC
    LDA $058A                   ; B9CF
    ASL A                       ; B9D2
    TAY                         ; B9D3
    LDA B1ED_B3AC,Y             ; B9D4
    CMP $057C                   ; B9D7
    BNE B1ED_B9A3               ; B9DA
    LDA B1ED_B3AB,Y             ; B9DC
    CMP $057D                   ; B9DF
    BNE B1ED_B9A3               ; B9E2
    JSR CheckCellCovered        ; B9E4
    RTS                         ; B9E7
CheckCellCovered:
; $0589 = 1 if the cell's type is 0, 2, 4 or 8, else 0 and the position moves back 8 px
    LDY $0583                   ; B9E8
    LDA $066D,Y                 ; B9EB
    CMP #$02                    ; B9EE
    BEQ B1ED_BA1C               ; B9F0
    LDY $0583                   ; B9F2
    LDA $066D,Y                 ; B9F5
    CMP #$04                    ; B9F8
    BEQ B1ED_BA1C               ; B9FA
    CMP #$00                    ; B9FC
    BEQ B1ED_BA1C               ; B9FE
    CMP #$08                    ; BA00
    BEQ B1ED_BA1C               ; BA02
    LDA #$00                    ; BA04
    STA $0589                   ; BA06
    LDA $057C                   ; BA09
    SEC                         ; BA0C
    SBC #$08                    ; BA0D
    STA $057C                   ; BA0F
    LDA $057D                   ; BA12
    SEC                         ; BA15
    SBC #$08                    ; BA16
    STA $057D                   ; BA18
    RTS                         ; BA1B
B1ED_BA1C:
    LDA #$01                    ; BA1C
    STA $0589                   ; BA1E
    RTS                         ; BA21
MarkCellsType8:
; table $CF6B: type 8
    LDA #$00                    ; BA22
    STA $0579                   ; BA24
    LDA #$FF                    ; BA27
    STA $057B                   ; BA29
B1ED_BA2C:
    LDA #$08                    ; BA2C
    STA $0584                   ; BA2E
    LDA $05E5                   ; BA31
    ASL A                       ; BA34
    TAY                         ; BA35
    LDA LCF6B,Y                 ; BA36
    STA $00                     ; BA39
    LDA LCF6B+1,Y               ; BA3B
    STA $01                     ; BA3E
    LDA $0579                   ; BA40
    ASL A                       ; BA43
    TAY                         ; BA44
    LDA ($00),Y                 ; BA45
    STA $057D                   ; BA47
    INY                         ; BA4A
    LDA ($00),Y                 ; BA4B
    STA $057C                   ; BA4D
    JSR MarkCellAtPosition      ; BA50
    LDA $0579                   ; BA53
    CMP $0614                   ; BA56
    BNE B1ED_BA2C               ; BA59
    RTS                         ; BA5B
DrawCellsType8:
; table $CF6B: the block at $0904
    LDA #$00                    ; BA5C
    STA $0579                   ; BA5E
B1ED_BA61:
    LDA $05E5                   ; BA61
    ASL A                       ; BA64
    TAY                         ; BA65
    LDA LCF6B,Y                 ; BA66
    STA $00                     ; BA69
    LDA LCF6B+1,Y               ; BA6B
    STA $01                     ; BA6E
    LDA $0579                   ; BA70
    ASL A                       ; BA73
    TAY                         ; BA74
    LDA ($00),Y                 ; BA75
    SEC                         ; BA77
    SBC #$08                    ; BA78
    STA $057D                   ; BA7A
    INY                         ; BA7D
    LDA ($00),Y                 ; BA7E
    SEC                         ; BA80
    SBC #$08                    ; BA81
    STA $057C                   ; BA83
    LDA #$09                    ; BA86
    STA $05                     ; BA88
    LDA #$04                    ; BA8A
    STA $04                     ; BA8C
    JSR QueueCellBlockAndWait   ; BA8E
    INC $0579                   ; BA91
    LDA $0579                   ; BA94
    CMP $0614                   ; BA97
    BNE B1ED_BA61               ; BA9A
    RTS                         ; BA9C
CountDownClock:
; every $2C frames: $05DD + 1 (up to $1E), seconds digit $05D1 - 1 drawn at PPU $06A2; at 9 CountDownClockTens; at 0 it goes back to 10, and with $05D2 and $05D3 at 0 the time is up: ClearAllObjects, $05DC = 2, SpawnType9
    INC $05D0                   ; BA9D
    LDA $05D0                   ; BAA0
    CMP #$2C                    ; BAA3
    BCC B1ED_BB0B               ; BAA5
    LDA $05DD                   ; BAA7
    CMP #$1E                    ; BAAA
    BCS B1ED_BAB1               ; BAAC
    INC $05DD                   ; BAAE
B1ED_BAB1:
    LDA #$00                    ; BAB1
    STA $05D0                   ; BAB3
    DEC $05D1                   ; BAB6
    LDA $05D1                   ; BAB9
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
    LDA $05D1                   ; BADB
    CMP #$00                    ; BADE
    BEQ B1ED_BAED               ; BAE0
    LDA $05D1                   ; BAE2
    CMP #$09                    ; BAE5
    BNE B1ED_BB0B               ; BAE7
    JSR CountDownClockTens      ; BAE9
    RTS                         ; BAEC
B1ED_BAED:
    LDA #$0A                    ; BAED
    STA $05D1                   ; BAEF
    LDA $05D2                   ; BAF2
    CMP #$00                    ; BAF5
    BNE B1ED_BB0B               ; BAF7
    LDA $05D3                   ; BAF9
    CMP #$00                    ; BAFC
    BNE B1ED_BB0B               ; BAFE
    JSR ClearAllObjects         ; BB00
    LDA #$02                    ; BB03
    STA $05DC                   ; BB05
    JSR SpawnType9              ; BB08
B1ED_BB0B:
    RTS                         ; BB0B
B1ED_BB0C:
    .byte $92
B1ED_BB0D:
    .byte $08,$80,$08,$82,$08,$84,$08,$86,$08,$88,$08,$8A,$08,$8C,$08,$8E
    .byte $08,$90,$08,$92,$08
CountDownClockTens:
; $05D2 - 1 drawn at PPU $06A0; at 5 CountDownClockMinutes; at 0, with minutes left, back to 6
    DEC $05D2                   ; BB22
    LDA $05D2                   ; BB25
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
    LDA $05D2                   ; BB47
    CMP #$00                    ; BB4A
    BEQ B1ED_BB59               ; BB4C
    LDA $05D2                   ; BB4E
    CMP #$05                    ; BB51
    BNE B1ED_BB66               ; BB53
    JSR CountDownClockMinutes   ; BB55
    RTS                         ; BB58
B1ED_BB59:
    LDA $05D3                   ; BB59
    CMP #$00                    ; BB5C
    BEQ B1ED_BB66               ; BB5E
    LDA #$06                    ; BB60
    STA $05D2                   ; BB62
    RTS                         ; BB65
B1ED_BB66:
    RTS                         ; BB66
CountDownClockMinutes:
; $05D3 - 1 drawn at PPU $069C
    DEC $05D3                   ; BB67
    LDA $05D3                   ; BB6A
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
    LDA $05D3                   ; BB8C
    CMP #$00                    ; BB8F
    BEQ B1ED_BB94               ; BB91
    RTS                         ; BB93
B1ED_BB94:
    RTS                         ; BB94
DecrementGemsLeft:
; units digit $05D4 - 1 drawn at PPU $06BA; at 9 DecrementGemsLeftTens, at 0 it becomes $0A
    DEC $05D4                   ; BB95
    LDA $05D4                   ; BB98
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
    LDA $05D4                   ; BBBA
    CMP #$00                    ; BBBD
    BEQ B1ED_BBCC               ; BBBF
    LDA $05D4                   ; BBC1
    CMP #$09                    ; BBC4
    BNE B1ED_BBD2               ; BBC6
    JSR DecrementGemsLeftTens   ; BBC8
    RTS                         ; BBCB
B1ED_BBCC:
    LDA #$0A                    ; BBCC
    STA $05D4                   ; BBCE
    RTS                         ; BBD1
B1ED_BBD2:
    RTS                         ; BBD2
B1ED_BBD3:
    .byte $12
B1ED_BBD4:
    .byte $08,$00,$08,$02,$08,$04,$08,$06,$08,$08,$08,$0A,$08,$0C,$08,$0E
    .byte $08,$10,$08,$12,$08
DecrementGemsLeftTens:
; $05D5 - 1 drawn at PPU $06B8; at 0 it becomes $0A
    DEC $05D5                   ; BBE9
    LDA $05D5                   ; BBEC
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
    LDA $05D5                   ; BC0E
    CMP #$00                    ; BC11
    BEQ B1ED_BC16               ; BC13
    RTS                         ; BC15
B1ED_BC16:
    LDA #$0A                    ; BC16
    STA $05D5                   ; BC18
    RTS                         ; BC1B
    .byte $60
IncrementGemsTaken:
; units digit $05D6 + 1 drawn at PPU $06FA; at 10 back to 0 and IncrementGemsTakenTens
    INC $05D6                   ; BC1D
    LDA $05D6                   ; BC20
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
    LDA $05D6                   ; BC42
    CMP #$0A                    ; BC45
    BEQ B1ED_BC4A               ; BC47
    RTS                         ; BC49
B1ED_BC4A:
    LDA #$00                    ; BC4A
    STA $05D6                   ; BC4C
    JSR IncrementGemsTakenTens  ; BC4F
    RTS                         ; BC52
IncrementGemsTakenTens:
; $05D7 + 1 drawn at PPU $06F8
    INC $05D7                   ; BC53
    LDA $05D7                   ; BC56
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
    LDY $058B                   ; BC79
    LDA $066D,Y                 ; BC7C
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
    INC $05D8                   ; BC97
    JSR DrawCounterDigit05D8    ; BC9A
    RTS                         ; BC9D
B1ED_BC9E:
    LDA #$10                    ; BC9E
    STA $0CDF                   ; BCA0
    LDA $05D8                   ; BCA3
    CLC                         ; BCA6
    ADC #$04                    ; BCA7
    STA $05D8                   ; BCA9
    JSR DrawCounterDigit05D8    ; BCAC
    RTS                         ; BCAF
B1ED_BCB0:
    LDA #$10                    ; BCB0
    STA $0CDF                   ; BCB2
    LDA $05D8                   ; BCB5
    CLC                         ; BCB8
    ADC #$05                    ; BCB9
    STA $05D8                   ; BCBB
    JSR DrawCounterDigit05D8    ; BCBE
    RTS                         ; BCC1
B1ED_BCC2:
    LDA #$10                    ; BCC2
    STA $0CDF                   ; BCC4
    LDA $05D8                   ; BCC7
    CLC                         ; BCCA
    ADC #$06                    ; BCCB
    STA $05D8                   ; BCCD
    JSR DrawCounterDigit05D8    ; BCD0
    RTS                         ; BCD3
B1ED_BCD4:
    LDA #$14                    ; BCD4
    STA $0CDF                   ; BCD6
    LDA $05D8                   ; BCD9
    CLC                         ; BCDC
    ADC #$08                    ; BCDD
    STA $05D8                   ; BCDF
    JSR DrawCounterDigit05D8    ; BCE2
    RTS                         ; BCE5
DrawCounterDigit05D8:
; carries $05D8 past 9 into DrawCounterDigit05D9, queues the digit block for $05D8 at screen offset $06CC
    LDA $05D8                   ; BCE6
    CMP #$0A                    ; BCE9
    BCC B1ED_BCF9               ; BCEB
    LDA $05D8                   ; BCED
    SEC                         ; BCF0
    SBC #$0A                    ; BCF1
    STA $05D8                   ; BCF3
    JSR DrawCounterDigit05D9    ; BCF6
B1ED_BCF9:
    LDA $05D8                   ; BCF9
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
    LDA $05D8                   ; BD1B
    CMP #$0A                    ; BD1E
    BEQ B1ED_BD23               ; BD20
    RTS                         ; BD22
B1ED_BD23:
    LDA #$00                    ; BD23
    STA $05D8                   ; BD25
    JSR DrawCounterDigit05D9    ; BD28
    RTS                         ; BD2B
DrawCounterDigit05D9:
; $05D9 + 1, queues its digit block at offset $06CA; carries past 9
    INC $05D9                   ; BD2C
RedrawCounterDigit05D9:
; DrawCounterDigit05D9 without the + 1: queues digit $05D9 at offset $06CA
    LDA $05D9                   ; BD2F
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
    LDA $05D9                   ; BD51
    CMP #$0A                    ; BD54
    BEQ B1ED_BD59               ; BD56
    RTS                         ; BD58
B1ED_BD59:
    LDA #$00                    ; BD59
    STA $05D9                   ; BD5B
    JSR DrawCounterDigit05DA    ; BD5E
    RTS                         ; BD61
DrawCounterDigit05DA:
; $05DA + 1, queues its digit at offset $06C8; past 9 back to 0 and DrawCounterDigit05DB
    INC $05DA                   ; BD62
RedrawCounterDigit05DA:
; DrawCounterDigit05DA without the + 1
    LDA $05DA                   ; BD65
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
    LDA $05DA                   ; BD87
    CMP #$0A                    ; BD8A
    BEQ B1ED_BD8F               ; BD8C
    RTS                         ; BD8E
B1ED_BD8F:
    LDA #$00                    ; BD8F
    STA $05DA                   ; BD91
    JSR DrawCounterDigit05DB    ; BD94
    RTS                         ; BD97
DrawCounterDigit05DB:
; $05DB + 1, queues its digit at offset $06C6; past 9 back to 0
    INC $05DB                   ; BD98
RedrawCounterDigit05DB:
; DrawCounterDigit05DB without the + 1
    LDA $05DB                   ; BD9B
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
    LDA $05DB                   ; BDBD
    CMP #$0A                    ; BDC0
    BEQ B1ED_BDC5               ; BDC2
    RTS                         ; BDC4
B1ED_BDC5:
    LDA #$00                    ; BDC5
    STA $05DB                   ; BDC7
    RTS                         ; BDCA
SpawnExitWhenGemsDone:
; while $05DC = 0 and both gems-left digits $05D4/$05D5 are $0A: after 60 frames $05DC = 1 and SpawnType7Slots2to8 at a random mowed cell (not the target cell)
    LDA $05DC                   ; BDCB
    CMP #$01                    ; BDCE
    BCS B1ED_BE2D               ; BDD0
    LDA $05D4                   ; BDD2
    CMP #$0A                    ; BDD5
    BNE B1ED_BE2D               ; BDD7
    LDA $05D5                   ; BDD9
    CMP #$0A                    ; BDDC
    BNE B1ED_BE2D               ; BDDE
    INC $05E6                   ; BDE0
    LDA $05E6                   ; BDE3
    CMP #$3C                    ; BDE6
    BCC B1ED_BE2D               ; BDE8
    LDA #$00                    ; BDEA
    STA $05E6                   ; BDEC
    LDA #$01                    ; BDEF
    STA $05DC                   ; BDF1
B1ED_BDF4:
    JSR RandomNext              ; BDF4
    LDA RandomSeed              ; BDF7
    AND #$7F                    ; BDF9
    STA $05AD                   ; BDFB
    CMP $058B                   ; BDFE
    BEQ B1ED_BDF4               ; BE01
    LDY $05AD                   ; BE03
    LDA $066D,Y                 ; BE06
    CMP #$02                    ; BE09
    BNE B1ED_BDF4               ; BE0B
    LDA $05AD                   ; BE0D
    ASL A                       ; BE10
    TAY                         ; BE11
    LDA B1ED_B2B0,Y             ; BE12
    STA $0C08                   ; BE15
    LDA B1ED_B2AF,Y             ; BE18
    STA $0C06                   ; BE1B
    LDA #$00                    ; BE1E
    STA $0C09                   ; BE20
    STA $0C07                   ; BE23
    STA $0C03                   ; BE26
    JSR SpawnType7Slots2to8     ; BE29
    RTS                         ; BE2C
B1ED_BE2D:
    RTS                         ; BE2D
CheckPlayerHitByClass5:
; player hit (bit 6 of $09E0) by a hit-class-5 object: $05DC = 2, then runs into DecrementCounter05D1
    LDA $09E0,X                 ; BE2E
    AND #$40                    ; BE31
    BEQ B1ED_BE2D               ; BE33
    LDA $09E0,X                 ; BE35
    AND #$3F                    ; BE38
    TAY                         ; BE3A
    LDA $09D0,Y                 ; BE3B
    CMP #$05                    ; BE3E
    BNE B1ED_BE2D               ; BE40
    LDA #$02                    ; BE42
    STA $05DC                   ; BE44
DecrementCounter05D1:
; sound $11, $05D1 - 1, draws its digit at offset $06A2, $05D8 + 1 (DrawCounterDigit05D8)
    LDA #$11                    ; BE47
    STA $0CDF                   ; BE49
    DEC $05D1                   ; BE4C
    LDA $05D1                   ; BE4F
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
    INC $05D8                   ; BE71
    JSR DrawCounterDigit05D8    ; BE74
    LDA $05D1                   ; BE77
    CMP #$00                    ; BE7A
    BEQ B1ED_BE7F               ; BE7C
    RTS                         ; BE7E
B1ED_BE7F:
    LDA $05D2                   ; BE7F
    CMP #$00                    ; BE82
    BEQ B1ED_BEB4               ; BE84
    DEC $05D2                   ; BE86
    LDA $05D2                   ; BE89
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
    STA $05D1                   ; BEAD
    JMP DecrementCounter05D1    ; BEB0
    .byte $60
B1ED_BEB4:
    LDA $05D3                   ; BEB4
    CMP #$00                    ; BEB7
    BEQ B1ED_BEE9               ; BEB9
    DEC $05D3                   ; BEBB
    LDA $05D3                   ; BEBE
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
    STA $05D2                   ; BEE2
    JMP B1ED_BE7F               ; BEE5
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
