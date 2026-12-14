; Pool Pro -- bank $10D, file $21A000-$21BFFF, CPU $A000-$BFFF
; code 7843 bytes, CPU data 24, graphics 0, untouched 1167
.segment "BANK_10D"

    .byte $0D
RunGame:
; entered by JMP $A001 from StartGameBank: TitleScreen, two empty routines, PlayGame, forever
    JSR TitleScreen             ; A001
    JSR EmptyRoutineA1C0        ; A004
    JSR EmptyRoutineA1C1        ; A007
    JSR PlayGame                ; A00A
    JMP RunGame                 ; A00D
    .byte $60
TitleScreen:
; loads stage 3; Up/Down/Select move the cursor $0801 between two lines (sound $10) and copy it to $09E0 each frame; A ends the screen
    LDA #$00                    ; A011
    STA $58                     ; A013
    LDA #$00                    ; A015
    STA $59                     ; A017
    LDA #$03                    ; A019
    JSR LoadStageNumber         ; A01B
    LDA #$00                    ; A01E
    STA $05CD                   ; A020
    LDA #$0B                    ; A023
    STA Addr8000Bank            ; A025
    JSR MapRom8000              ; A027
    LDA #$80                    ; A02A
    STA $00                     ; A02C
    LDA #$00                    ; A02E
    STA $01                     ; A030
    LDA #$0C                    ; A032
    STA $B2                     ; A034
    JSR SetSpriteChrBanks       ; A036
    LDA #$01                    ; A039
    STA $04                     ; A03B
    LDA #$97                    ; A03D
    STA $05                     ; A03F
    JSR LoadPaletteBlocks       ; A041
    JSR ScreenOn                ; A044
    LDA #$00                    ; A047
    STA EVTType                 ; A049
    STA $0801                   ; A04C
B10D_A04F:
    JSR EndFrame                ; A04F
    LDA #$0A                    ; A052
    STA $04                     ; A054
    LDA #$02                    ; A056
    STA $05                     ; A058
    LDA #$0A                    ; A05A
    STA $02                     ; A05C
    LDA #$02                    ; A05E
    STA $03                     ; A060
    LDA #$0A                    ; A062
    STA $06                     ; A064
    LDA #$01                    ; A066
    STA $07                     ; A068
    JSR QueueScreenBlock        ; A06A
    LDA #$6A                    ; A06D
    STA $04                     ; A06F
    LDA #$02                    ; A071
    STA $05                     ; A073
    LDA #$6A                    ; A075
    STA $02                     ; A077
    LDA #$02                    ; A079
    STA $03                     ; A07B
    LDA #$0B                    ; A07D
    STA $06                     ; A07F
    LDA #$01                    ; A081
    STA $07                     ; A083
    JSR QueueScreenBlock        ; A085
    LDX $0801                   ; A088
    LDA LD09D,X                 ; A08B
    STA $04                     ; A08E
    LDA LD0A9,X                 ; A090
    STA $05                     ; A093
    LDA LD0B5,X                 ; A095
    STA $02                     ; A098
    LDA LD0BF,X                 ; A09A
    STA $03                     ; A09D
    LDA LD0C9,X                 ; A09F
    STA $06                     ; A0A2
    LDA LD0CC,X                 ; A0A4
    STA $07                     ; A0A7
    JSR QueueScreenBlock        ; A0A9
    JSR JmpClrACTFun            ; A0AC
    JSR JmpReadPadsTwice        ; A0AF
    LDA #$0B                    ; A0B2
    STA Addr8000Bank            ; A0B4
    JSR MapRom8000              ; A0B6
    LDA #$00                    ; A0B9
    STA $AD                     ; A0BB
    LDY EVTType                 ; A0BD
    LDA LD006,Y                 ; A0C0
    LDX $0801                   ; A0C3
    LDY LD04D,X                 ; A0C6
    LDX #$40                    ; A0C9
    JSR DrawSpriteAt            ; A0CB
    INC EVTType                 ; A0CE
    LDA EVTType                 ; A0D1
    CMP #$08                    ; A0D4
    BCC B10D_A0DD               ; A0D6
    LDA #$00                    ; A0D8
    STA EVTType                 ; A0DA
B10D_A0DD:
    LDA PadPressed              ; A0DD
    AND #$08                    ; A0DF
    BNE B10D_A0F8               ; A0E1
    LDA PadPressed              ; A0E3
    AND #$20                    ; A0E5
    BNE B10D_A0F8               ; A0E7
    LDA PadPressed              ; A0E9
    AND #$04                    ; A0EB
    BNE B10D_A0F8               ; A0ED
    LDA PadPressed              ; A0EF
    AND #$20                    ; A0F1
    BNE B10D_A0F8               ; A0F3
    JMP B10D_A10C               ; A0F5
B10D_A0F8:
    LDA #$10                    ; A0F8
    STA $05CD                   ; A0FA
    INC $0801                   ; A0FD
    LDA $0801                   ; A100
    CMP #$02                    ; A103
    BCC B10D_A10C               ; A105
    LDA #$00                    ; A107
    STA $0801                   ; A109
B10D_A10C:
    LDA $0801                   ; A10C
    STA $09E0                   ; A10F
    LDA PadPressed              ; A112
    AND #$80                    ; A114
    BNE B10D_A17D               ; A116
    JSR EndFrame                ; A118
    LDA $06F2                   ; A11B
    CMP #$00                    ; A11E
    BNE B10D_A143               ; A120
    JSR EndFrame                ; A122
    LDA #$E3                    ; A125
    STA $04                     ; A127
    LDA #$02                    ; A129
    STA $05                     ; A12B
    LDA #$C3                    ; A12D
    STA $02                     ; A12F
    LDA #$02                    ; A131
    STA $03                     ; A133
    LDA #$18                    ; A135
    STA $06                     ; A137
    LDA #$01                    ; A139
    STA $07                     ; A13B
    JSR QueueScreenBlock        ; A13D
    JMP B10D_A168               ; A140
B10D_A143:
    JSR EndFrame                ; A143
    LDA $06F2                   ; A146
    CMP #$08                    ; A149
    BNE B10D_A168               ; A14B
    LDA #$C3                    ; A14D
    STA $04                     ; A14F
    LDA #$02                    ; A151
    STA $05                     ; A153
    LDA #$C3                    ; A155
    STA $02                     ; A157
    LDA #$02                    ; A159
    STA $03                     ; A15B
    LDA #$18                    ; A15D
    STA $06                     ; A15F
    LDA #$01                    ; A161
    STA $07                     ; A163
    JSR QueueScreenBlock        ; A165
B10D_A168:
    INC $06F2                   ; A168
    LDA $06F2                   ; A16B
    CMP #$0F                    ; A16E
    BCC B10D_A177               ; A170
    LDA #$00                    ; A172
    STA $06F2                   ; A174
B10D_A177:
    JSR EndFrame                ; A177
    JMP B10D_A04F               ; A17A
B10D_A17D:
    JSR EndFrame                ; A17D
    LDA #$0A                    ; A180
    STA $04                     ; A182
    LDA #$02                    ; A184
    STA $05                     ; A186
    LDA #$0A                    ; A188
    STA $02                     ; A18A
    LDA #$02                    ; A18C
    STA $03                     ; A18E
    LDA #$0A                    ; A190
    STA $06                     ; A192
    LDA #$01                    ; A194
    STA $07                     ; A196
    JSR QueueScreenBlock        ; A198
    LDA #$6A                    ; A19B
    STA $04                     ; A19D
    LDA #$02                    ; A19F
    STA $05                     ; A1A1
    LDA #$6A                    ; A1A3
    STA $02                     ; A1A5
    LDA #$02                    ; A1A7
    STA $03                     ; A1A9
    LDA #$0B                    ; A1AB
    STA $06                     ; A1AD
    LDA #$01                    ; A1AF
    STA $07                     ; A1B1
    JSR QueueScreenBlock        ; A1B3
    JSR JmpClrACTFun            ; A1B6
    JSR EndFrame                ; A1B9
    JSR ScreenOff               ; A1BC
    RTS                         ; A1BF
EmptyRoutineA1C0:
; RTS only, called once a loop by RunGame
    RTS                         ; A1C0
EmptyRoutineA1C1:
; RTS only, called once a loop by RunGame
    RTS                         ; A1C1
PlayGame:
; two players ($09E0 = 1) goes to $A328; else loads stage 0 and draws the cup panels for cup $09C3, then the game
    LDA $09E0                   ; A1C2
    CMP #$01                    ; A1C5
    BNE B10D_A1D2               ; A1C7
    JSR JmpClrACTFun            ; A1C9
    JSR EndFrame                ; A1CC
    JMP B10D_A328               ; A1CF
B10D_A1D2:
    JSR JmpClrACTFun            ; A1D2
    JSR EndFrame                ; A1D5
    LDA #$00                    ; A1D8
    STA $58                     ; A1DA
    LDA #$00                    ; A1DC
    STA $59                     ; A1DE
    LDA #$00                    ; A1E0
    JSR LoadStageNumber         ; A1E2
    JSR ScreenOn                ; A1E5
    LDA #$00                    ; A1E8
    STA $09CB                   ; A1EA
    LDA $09C3                   ; A1ED
    CMP #$00                    ; A1F0
    BNE B10D_A1F7               ; A1F2
    JMP B10D_A311               ; A1F4
B10D_A1F7:
    LDA #$00                    ; A1F7
    STA $09CB                   ; A1F9
    LDA $09C3                   ; A1FC
    CMP #$03                    ; A1FF
    BCC B10D_A254               ; A201
B10D_A203:
    JSR EndFrame                ; A203
    LDY $09CB                   ; A206
    LDA LD169,Y                 ; A209
    STA $04                     ; A20C
    LDA LD16F,Y                 ; A20E
    STA $05                     ; A211
    LDA LD15D,Y                 ; A213
    STA $02                     ; A216
    LDA LD163,Y                 ; A218
    STA $03                     ; A21B
    LDA #$0C                    ; A21D
    STA $06                     ; A21F
    LDA #$02                    ; A221
    STA $07                     ; A223
    JSR QueueScreenBlock        ; A225
    LDA LD169,Y                 ; A228
    STA $04                     ; A22B
    LDA LD16F,Y                 ; A22D
    STA $05                     ; A230
    LDA LD15D,Y                 ; A232
    STA $02                     ; A235
    LDA LD163,Y                 ; A237
    STA $03                     ; A23A
    LDA #$0C                    ; A23C
    STA $06                     ; A23E
    LDA #$02                    ; A240
    STA $07                     ; A242
    JSR QueueScreenBlock_2      ; A244
    JSR EndFrame                ; A247
    INC $09CB                   ; A24A
    LDA $09CB                   ; A24D
    CMP #$06                    ; A250
    BCC B10D_A203               ; A252
B10D_A254:
    LDA #$00                    ; A254
    STA $09CB                   ; A256
    LDA $09C3                   ; A259
    CMP #$02                    ; A25C
    BCC B10D_A2B1               ; A25E
B10D_A260:
    JSR EndFrame                ; A260
    LDY $09CB                   ; A263
    LDA LD151,Y                 ; A266
    STA $04                     ; A269
    LDA LD157,Y                 ; A26B
    STA $05                     ; A26E
    LDA LD145,Y                 ; A270
    STA $02                     ; A273
    LDA LD14B,Y                 ; A275
    STA $03                     ; A278
    LDA #$0C                    ; A27A
    STA $06                     ; A27C
    LDA #$02                    ; A27E
    STA $07                     ; A280
    JSR QueueScreenBlock        ; A282
    LDA LD151,Y                 ; A285
    STA $04                     ; A288
    LDA LD157,Y                 ; A28A
    STA $05                     ; A28D
    LDA LD145,Y                 ; A28F
    STA $02                     ; A292
    LDA LD14B,Y                 ; A294
    STA $03                     ; A297
    LDA #$0C                    ; A299
    STA $06                     ; A29B
    LDA #$02                    ; A29D
    STA $07                     ; A29F
    JSR QueueScreenBlock_2      ; A2A1
    JSR EndFrame                ; A2A4
    INC $09CB                   ; A2A7
    LDA $09CB                   ; A2AA
    CMP #$06                    ; A2AD
    BCC B10D_A260               ; A2AF
B10D_A2B1:
    LDA #$00                    ; A2B1
    STA $09CB                   ; A2B3
    LDA $09C3                   ; A2B6
    CMP #$01                    ; A2B9
    BCC B10D_A311               ; A2BB
B10D_A2BD:
    JSR EndFrame                ; A2BD
    LDY $09CB                   ; A2C0
    LDA LD139,Y                 ; A2C3
    STA $04                     ; A2C6
    LDA LD13F,Y                 ; A2C8
    STA $05                     ; A2CB
    LDA LD12D,Y                 ; A2CD
    STA $02                     ; A2D0
    LDA LD133,Y                 ; A2D2
    STA $03                     ; A2D5
    LDA #$0C                    ; A2D7
    STA $06                     ; A2D9
    LDA #$02                    ; A2DB
    STA $07                     ; A2DD
    JSR QueueScreenBlock        ; A2DF
    LDA LD139,Y                 ; A2E2
    STA $04                     ; A2E5
    LDA LD13F,Y                 ; A2E7
    STA $05                     ; A2EA
    LDA LD12D,Y                 ; A2EC
    STA $02                     ; A2EF
    LDA LD133,Y                 ; A2F1
    STA $03                     ; A2F4
    LDA #$0C                    ; A2F6
    STA $06                     ; A2F8
    LDA #$02                    ; A2FA
    STA $07                     ; A2FC
    JSR QueueScreenBlock_2      ; A2FE
    JSR EndFrame                ; A301
    INC $09CB                   ; A304
    LDA $09CB                   ; A307
    CMP #$06                    ; A30A
    BCC B10D_A2BD               ; A30C
    JMP B10D_A311               ; A30E
B10D_A311:
    LDA #$00                    ; A311
    STA $09CB                   ; A313
B10D_A316:
    JSR JmpReadPadsTwice        ; A316
    LDA PadPressed              ; A319
    AND #$80                    ; A31B
    BNE B10D_A322               ; A31D
    JMP B10D_A316               ; A31F
B10D_A322:
    JSR ScreenOff               ; A322
    JMP B10D_A333               ; A325
B10D_A328:
    JSR ScreenOff               ; A328
    LDA #$01                    ; A32B
    STA $09C3                   ; A32D
    STA $09E3                   ; A330
B10D_A333:
    LDY #$00                    ; A333
B10D_A335:
    LDA #$00                    ; A335
    STA $0600,Y                 ; A337
    INY                         ; A33A
    STY $06F0                   ; A33B
    LDA $06F0                   ; A33E
    CMP #$FF                    ; A341
    BNE B10D_A335               ; A343
    LDY #$00                    ; A345
    LDY #$00                    ; A347
B10D_A349:
    LDA #$00                    ; A349
    STA EVTType,Y               ; A34B
    STA $0A00,Y                 ; A34E
    INY                         ; A351
    STY $06F0                   ; A352
    LDA $06F0                   ; A355
    CMP #$FF                    ; A358
    BNE B10D_A349               ; A35A
    LDA $09C3                   ; A35C
    CMP #$00                    ; A35F
    BNE B10D_A387               ; A361
    LDA LD0D0                   ; A363
    STA $09C0                   ; A366
    LDA LD0D1                   ; A369
    STA $09C1                   ; A36C
    LDA LD0D2                   ; A36F
    STA $06A1                   ; A372
    LDA LD0D3                   ; A375
    STA $06B6                   ; A378
    LDA LD0D4                   ; A37B
    STA $06DF                   ; A37E
    STA $06C7                   ; A381
    JMP B10D_A3FE               ; A384
B10D_A387:
    LDA $09C3                   ; A387
    CMP #$01                    ; A38A
    BNE B10D_A3B2               ; A38C
    LDA LD0D6                   ; A38E
    STA $09C0                   ; A391
    LDA LD0D7                   ; A394
    STA $09C1                   ; A397
    LDA LD0D8                   ; A39A
    STA $06A1                   ; A39D
    LDA LD0D9                   ; A3A0
    STA $06B6                   ; A3A3
    LDA LD0DA                   ; A3A6
    STA $06DF                   ; A3A9
    STA $06C7                   ; A3AC
    JMP B10D_A487               ; A3AF
B10D_A3B2:
    LDA $09C3                   ; A3B2
    CMP #$02                    ; A3B5
    BNE B10D_A3DD               ; A3B7
    LDA LD0DC                   ; A3B9
    STA $09C0                   ; A3BC
    LDA LD0DD                   ; A3BF
    STA $09C1                   ; A3C2
    LDA LD0DE                   ; A3C5
    STA $06A1                   ; A3C8
    LDA LD0DF                   ; A3CB
    STA $06B6                   ; A3CE
    LDA LD0E0                   ; A3D1
    STA $06DF                   ; A3D4
    STA $06C7                   ; A3D7
    JMP B10D_A3FE               ; A3DA
B10D_A3DD:
    LDA LD0E2                   ; A3DD
    STA $09C0                   ; A3E0
    LDA LD0E3                   ; A3E3
    STA $09C1                   ; A3E6
    LDA LD0E4                   ; A3E9
    STA $06A1                   ; A3EC
    LDA LD0E5                   ; A3EF
    STA $06B6                   ; A3F2
    LDA LD0E6                   ; A3F5
    STA $06DF                   ; A3F8
    STA $06C7                   ; A3FB
B10D_A3FE:
    LDA #$00                    ; A3FE
    STA $58                     ; A400
    LDA #$00                    ; A402
    STA $59                     ; A404
    LDA #$01                    ; A406
    JSR LoadStageNumber         ; A408
    JSR ScreenOn                ; A40B
    LDA #$0B                    ; A40E
    STA Addr8000Bank            ; A410
    JSR MapRom8000              ; A412
    LDA #$00                    ; A415
    STA $00                     ; A417
    LDA #$00                    ; A419
    STA $01                     ; A41B
    LDA #$0C                    ; A41D
    STA $B2                     ; A41F
    JSR SetSpriteChrBanks       ; A421
    LDA #$19                    ; A424
    STA $04                     ; A426
    LDA #$95                    ; A428
    STA $05                     ; A42A
    JSR LoadPaletteBlocks       ; A42C
    JSR ScreenOn                ; A42F
    LDY #$00                    ; A432
B10D_A434:
    LDA LD07D,Y                 ; A434
    STA $0630,Y                 ; A437
    LDA LD08D,Y                 ; A43A
    STA $0650,Y                 ; A43D
    INY                         ; A440
    STY $06F2                   ; A441
    LDA $06F2                   ; A444
    CMP $06A1                   ; A447
    BCC B10D_A434               ; A44A
    LDA #$00                    ; A44C
    STA $0808                   ; A44E
    LDA #$09                    ; A451
    STA $0690                   ; A453
    LDA #$00                    ; A456
    STA $080A                   ; A458
    LDA #$01                    ; A45B
    STA $06C1                   ; A45D
    LDA #$00                    ; A460
    STA $0920                   ; A462
    STA $0921                   ; A465
    STA $0922                   ; A468
    STA $0923                   ; A46B
    STA $0926                   ; A46E
    STA $09E9                   ; A471
    STA $09EA                   ; A474
    STA $09EB                   ; A477
    LDA #$3C                    ; A47A
    STA $09C4                   ; A47C
    LDA #$FF                    ; A47F
    STA $0A10                   ; A481
    JMP EvaluateShot            ; A484
B10D_A487:
    LDA #$00                    ; A487
    STA $58                     ; A489
    LDA #$00                    ; A48B
    STA $59                     ; A48D
    LDA #$01                    ; A48F
    JSR LoadStageNumber         ; A491
    JSR ScreenOn                ; A494
    LDA #$0B                    ; A497
    STA Addr8000Bank            ; A499
    JSR MapRom8000              ; A49B
    LDA #$00                    ; A49E
    STA $00                     ; A4A0
    LDA #$00                    ; A4A2
    STA $01                     ; A4A4
    LDA #$0C                    ; A4A6
    STA $B2                     ; A4A8
    JSR SetSpriteChrBanks       ; A4AA
    LDA #$19                    ; A4AD
    STA $04                     ; A4AF
    LDA #$95                    ; A4B1
    STA $05                     ; A4B3
    JSR LoadPaletteBlocks       ; A4B5
    JSR ScreenOn                ; A4B8
    JSR EndFrame                ; A4BB
    LDA $09E0                   ; A4BE
    CMP #$01                    ; A4C1
    BNE B10D_A53A               ; A4C3
    JSR EndFrame                ; A4C5
    LDA #$80                    ; A4C8
    STA $04                     ; A4CA
    LDA #$05                    ; A4CC
    STA $05                     ; A4CE
    LDA #$02                    ; A4D0
    STA $02                     ; A4D2
    LDA #$03                    ; A4D4
    STA $03                     ; A4D6
    LDA #$0C                    ; A4D8
    STA $06                     ; A4DA
    LDA #$02                    ; A4DC
    STA $07                     ; A4DE
    JSR QueueScreenBlock        ; A4E0
    LDA #$80                    ; A4E3
    STA $04                     ; A4E5
    LDA #$05                    ; A4E7
    STA $05                     ; A4E9
    LDA #$02                    ; A4EB
    STA $02                     ; A4ED
    LDA #$03                    ; A4EF
    STA $03                     ; A4F1
    LDA #$0C                    ; A4F3
    STA $06                     ; A4F5
    LDA #$02                    ; A4F7
    STA $07                     ; A4F9
    JSR QueueScreenBlock_2      ; A4FB
    JSR EndFrame                ; A4FE
    LDA #$C0                    ; A501
    STA $04                     ; A503
    LDA #$05                    ; A505
    STA $05                     ; A507
    LDA #$42                    ; A509
    STA $02                     ; A50B
    LDA #$03                    ; A50D
    STA $03                     ; A50F
    LDA #$0C                    ; A511
    STA $06                     ; A513
    LDA #$02                    ; A515
    STA $07                     ; A517
    JSR QueueScreenBlock        ; A519
    LDA #$C0                    ; A51C
    STA $04                     ; A51E
    LDA #$05                    ; A520
    STA $05                     ; A522
    LDA #$42                    ; A524
    STA $02                     ; A526
    LDA #$03                    ; A528
    STA $03                     ; A52A
    LDA #$0C                    ; A52C
    STA $06                     ; A52E
    LDA #$02                    ; A530
    STA $07                     ; A532
    JSR QueueScreenBlock_2      ; A534
    JSR EndFrame                ; A537
B10D_A53A:
    LDY #$00                    ; A53A
B10D_A53C:
    LDA LD069,Y                 ; A53C
    STA $0630,Y                 ; A53F
    LDA LD073,Y                 ; A542
    STA $0650,Y                 ; A545
    INY                         ; A548
    STY $06F2                   ; A549
    LDA $06F2                   ; A54C
    CMP $06A1                   ; A54F
    BCC B10D_A53C               ; A552
    LDA #$00                    ; A554
    STA $0808                   ; A556
    LDA #$09                    ; A559
    STA $0690                   ; A55B
    LDA #$00                    ; A55E
    STA $080A                   ; A560
    LDA #$01                    ; A563
    STA $06C1                   ; A565
    LDA #$00                    ; A568
    STA $0920                   ; A56A
    STA $0921                   ; A56D
    STA $0922                   ; A570
    STA $0923                   ; A573
    STA $0926                   ; A576
    STA $09E9                   ; A579
    STA $09EA                   ; A57C
    STA $09EB                   ; A57F
    LDA #$3C                    ; A582
    STA $09C4                   ; A584
    LDA #$FF                    ; A587
    STA $0A10                   ; A589
    JMP EvaluateShot            ; A58C
RespotBallsAndPlaceCue:
; phase after a shot that needs it (JMPs from EvaluateShot, $B0C6): balls queued in $0A32/$0A33/$0A35 go back on the table at a free spot near ($B4,$60), the panel is redrawn, the cue ball is put at ($4B,$60) or a free spot, then PlaceCueBallLoop
    JSR EndFrame                ; A58F
    LDA $0A32                   ; A592
    CMP #$00                    ; A595
    BNE B10D_A59C               ; A597
    JMP B10D_A709               ; A599
B10D_A59C:
    LDA $0A32                   ; A59C
    STA $0A34                   ; A59F
B10D_A5A2:
    DEC $06C5                   ; A5A2
    DEC $0A30                   ; A5A5
    LDA $09E9                   ; A5A8
    CMP #$00                    ; A5AB
    BEQ B10D_A5B5               ; A5AD
    DEC $09E9                   ; A5AF
    JMP B10D_A5BD               ; A5B2
B10D_A5B5:
    DEC $09EA                   ; A5B5
    LDA #$09                    ; A5B8
    STA $09E9                   ; A5BA
B10D_A5BD:
    INC $06DF                   ; A5BD
    LDY $0A31                   ; A5C0
    LDA $0A30                   ; A5C3
    STA $0A20,Y                 ; A5C6
    LDX $0A34                   ; A5C9
    LDA #$00                    ; A5CC
    STA $08E0,X                 ; A5CE
    LDA #$B4                    ; A5D1
    STA $0630,X                 ; A5D3
    LDA #$60                    ; A5D6
    STA $0650,X                 ; A5D8
    LDY #$01                    ; A5DB
B10D_A5DD:
    STY $06B8                   ; A5DD
    LDA $0A34                   ; A5E0
    CMP $06B8                   ; A5E3
    BEQ B10D_A60B               ; A5E6
    LDA $0630,Y                 ; A5E8
    CMP #$AC                    ; A5EB
    BCC B10D_A60B               ; A5ED
    CMP #$BC                    ; A5EF
    BCS B10D_A60B               ; A5F1
    LDA $0650,Y                 ; A5F3
    CMP #$58                    ; A5F6
    BCC B10D_A60B               ; A5F8
    CMP #$68                    ; A5FA
    BCS B10D_A60B               ; A5FC
    LDA #$80                    ; A5FE
    STA $0630,X                 ; A600
    LDA #$60                    ; A603
    STA $0650,X                 ; A605
    JMP B10D_A61A               ; A608
B10D_A60B:
    INY                         ; A60B
    STY $06B7                   ; A60C
    LDA $06B7                   ; A60F
    CMP $06A1                   ; A612
    BCC B10D_A5DD               ; A615
    JMP B10D_A6D4               ; A617
B10D_A61A:
    LDY #$01                    ; A61A
B10D_A61C:
    STY $06B8                   ; A61C
    LDA $0A34                   ; A61F
    CMP $06B8                   ; A622
    BEQ B10D_A64A               ; A625
    LDA $0630,Y                 ; A627
    CMP #$78                    ; A62A
    BCC B10D_A64A               ; A62C
    CMP #$88                    ; A62E
    BCS B10D_A64A               ; A630
    LDA $0650,Y                 ; A632
    CMP #$58                    ; A635
    BCC B10D_A64A               ; A637
    CMP #$68                    ; A639
    BCS B10D_A64A               ; A63B
    LDA #$60                    ; A63D
    STA $0630,X                 ; A63F
    LDA #$60                    ; A642
    STA $0650,X                 ; A644
    JMP B10D_A659               ; A647
B10D_A64A:
    INY                         ; A64A
    STY $06B7                   ; A64B
    LDA $06B7                   ; A64E
    CMP $06A1                   ; A651
    BCC B10D_A61C               ; A654
    JMP B10D_A6D4               ; A656
B10D_A659:
    LDY #$01                    ; A659
B10D_A65B:
    STY $06B8                   ; A65B
    LDA $0A34                   ; A65E
    CMP $06B8                   ; A661
    BEQ B10D_A689               ; A664
    LDA $0630,Y                 ; A666
    CMP #$58                    ; A669
    BCC B10D_A689               ; A66B
    CMP #$68                    ; A66D
    BCS B10D_A689               ; A66F
    LDA $0650,Y                 ; A671
    CMP #$58                    ; A674
    BCC B10D_A689               ; A676
    CMP #$68                    ; A678
    BCS B10D_A689               ; A67A
    LDA #$C8                    ; A67C
    STA $0630,X                 ; A67E
    LDA #$60                    ; A681
    STA $0650,X                 ; A683
    JMP B10D_A698               ; A686
B10D_A689:
    INY                         ; A689
    STY $06B7                   ; A68A
    LDA $06B7                   ; A68D
    CMP $06A1                   ; A690
    BCC B10D_A65B               ; A693
    JMP B10D_A6D4               ; A695
B10D_A698:
    LDY #$01                    ; A698
B10D_A69A:
    STY $06B8                   ; A69A
    LDA $0A34                   ; A69D
    CMP $06B8                   ; A6A0
    BEQ B10D_A6C8               ; A6A3
    LDA $0630,Y                 ; A6A5
    CMP #$C0                    ; A6A8
    BCC B10D_A6C8               ; A6AA
    CMP #$D0                    ; A6AC
    BCS B10D_A6C8               ; A6AE
    LDA $0650,Y                 ; A6B0
    CMP #$58                    ; A6B3
    BCC B10D_A6C8               ; A6B5
    CMP #$68                    ; A6B7
    BCS B10D_A6C8               ; A6B9
    LDA #$A0                    ; A6BB
    STA $0630,X                 ; A6BD
    LDA #$60                    ; A6C0
    STA $0650,X                 ; A6C2
    JMP B10D_A6D4               ; A6C5
B10D_A6C8:
    INY                         ; A6C8
    STY $06B7                   ; A6C9
    LDA $06B7                   ; A6CC
    CMP $06A1                   ; A6CF
    BCC B10D_A69A               ; A6D2
B10D_A6D4:
    LDA $0A35                   ; A6D4
    CMP #$00                    ; A6D7
    BEQ B10D_A6E9               ; A6D9
    .byte $AD
; data region $21A6DC-$21A6DC (code): code reachable from executed code but not decoded: BEQ fall-through at $A6D9
    .byte $35,$0A
; data region $21A6DE-$21A6E8 (code): code reachable from executed code but not decoded: LDA fall-through at $A6DB, reached by BEQ fall-through at $A6D9
    .byte $8D,$34,$0A,$A9,$00,$8D,$35,$0A,$4C,$A2,$A5
B10D_A6E9:
    LDA $0A33                   ; A6E9
    CMP #$00                    ; A6EC
    BEQ B10D_A6FE               ; A6EE
    LDA $0A33                   ; A6F0
    STA $0A34                   ; A6F3
    LDA #$00                    ; A6F6
    STA $0A33                   ; A6F8
    JMP B10D_A5A2               ; A6FB
B10D_A6FE:
    LDA #$00                    ; A6FE
    STA $0A32                   ; A700
    STA $0A33                   ; A703
    STA $0A35                   ; A706
B10D_A709:
    LDA #$00                    ; A709
    STA $09ED                   ; A70B
    STA $080F                   ; A70E
    STA $0610                   ; A711
    STA $08E0                   ; A714
    JSR EndFrame                ; A717
    JSR EndFrame                ; A71A
    LDA $09E0                   ; A71D
    CMP #$01                    ; A720
    BEQ B10D_A727               ; A722
    JMP B10D_A772               ; A724
B10D_A727:
    LDA #$00                    ; A727
    STA $0A10                   ; A729
    LDA $09E3                   ; A72C
    CMP #$00                    ; A72F
    BEQ B10D_A754               ; A731
    LDA #$8E                    ; A733
    STA $04                     ; A735
    LDA #$05                    ; A737
    STA $05                     ; A739
    LDA #$02                    ; A73B
    STA $02                     ; A73D
    LDA #$03                    ; A73F
    STA $03                     ; A741
    LDA #$02                    ; A743
    STA $06                     ; A745
    LDA #$02                    ; A747
    STA $07                     ; A749
    JSR QueueScreenBlock        ; A74B
    JSR EndFrame                ; A74E
    JMP B10D_A772               ; A751
B10D_A754:
    LDA #$80                    ; A754
    STA $04                     ; A756
    LDA #$05                    ; A758
    STA $05                     ; A75A
    LDA #$02                    ; A75C
    STA $02                     ; A75E
    LDA #$03                    ; A760
    STA $03                     ; A762
    LDA #$02                    ; A764
    STA $06                     ; A766
    LDA #$02                    ; A768
    STA $07                     ; A76A
    JSR QueueScreenBlock        ; A76C
    JSR EndFrame                ; A76F
B10D_A772:
    LDA #$00                    ; A772
    STA $080F                   ; A774
    STA $08E0                   ; A777
    STA $06DE                   ; A77A
    LDA #$4B                    ; A77D
    STA $0630                   ; A77F
    LDA #$60                    ; A782
    STA $0650                   ; A784
    LDX #$01                    ; A787
B10D_A789:
    LDA $0630,X                 ; A789
    CMP #$43                    ; A78C
    BCC B10D_A7AC               ; A78E
    CMP #$53                    ; A790
    BCS B10D_A7AC               ; A792
    LDA $0650,X                 ; A794
    CMP #$58                    ; A797
    BCC B10D_A7AC               ; A799
    CMP #$68                    ; A79B
    BCS B10D_A7AC               ; A79D
    LDA #$3B                    ; A79F
    STA $0630                   ; A7A1
    LDA #$60                    ; A7A4
    STA $0650                   ; A7A6
    JMP B10D_A7BB               ; A7A9
B10D_A7AC:
    INX                         ; A7AC
    STX $06B7                   ; A7AD
    LDA $06B7                   ; A7B0
    CMP $06A1                   ; A7B3
    BCC B10D_A789               ; A7B6
    JMP PlaceCueBallLoop        ; A7B8
B10D_A7BB:
    LDX #$01                    ; A7BB
B10D_A7BD:
    LDA $0630,X                 ; A7BD
    CMP #$33                    ; A7C0
    BCC B10D_A7AC               ; A7C2
    CMP #$43                    ; A7C4
    BCS B10D_A7AC               ; A7C6
    LDA $0650,X                 ; A7C8
    CMP #$58                    ; A7CB
    BCC B10D_A7AC               ; A7CD
    CMP #$68                    ; A7CF
    BCS B10D_A7DD               ; A7D1
    LDA #$3F                    ; A7D3
    STA $0630                   ; A7D5
    LDA #$91                    ; A7D8
    STA $0650                   ; A7DA
B10D_A7DD:
    INX                         ; A7DD
    STX $06B7                   ; A7DE
    LDA $06B7                   ; A7E1
    CMP $06A1                   ; A7E4
    BCC B10D_A7BD               ; A7E7
PlaceCueBallLoop:
; per frame: the D-pad moves the cue ball ($0630/$0650) inside the cushions without touching another ball, the panel and balls are drawn; A ends it (StartAiming)
    JSR JmpReadPadsTwice        ; A7E9
    LDA PadPressed              ; A7EC
    AND #$80                    ; A7EE
    BEQ B10D_A7FD               ; A7F0
    LDA #$00                    ; A7F2
    STA $0600                   ; A7F4
    STA $06A2                   ; A7F7
    JMP StartAiming             ; A7FA
B10D_A7FD:
    LDA $0630                   ; A7FD
    CLC                         ; A800
    ADC #$08                    ; A801
    STA $095B                   ; A803
    LDA $0630                   ; A806
    SEC                         ; A809
    SBC #$08                    ; A80A
    STA $095A                   ; A80C
    LDA $0650                   ; A80F
    CLC                         ; A812
    ADC #$08                    ; A813
    STA $095D                   ; A815
    LDA $0650                   ; A818
    SEC                         ; A81B
    SBC #$08                    ; A81C
    STA $095C                   ; A81E
    LDA PadHeld                 ; A821
    AND #$02                    ; A823
    BEQ B10D_A89A               ; A825
    LDA $0630                   ; A827
    CMP #$2B                    ; A82A
    BEQ B10D_A830               ; A82C
    BCS B10D_A838               ; A82E
B10D_A830:
    LDA #$2B                    ; A830
    STA $0630                   ; A832
    JMP B10D_A9BF               ; A835
B10D_A838:
    LDA $0630                   ; A838
    CMP #$2F                    ; A83B
    BCS B10D_A849               ; A83D
    LDA $0650                   ; A83F
    CMP #$2F                    ; A842
    BCS B10D_A849               ; A844
    JMP B10D_A9BF               ; A846
B10D_A849:
    LDA $0630                   ; A849
    CMP #$2F                    ; A84C
    BCS B10D_A85A               ; A84E
    LDA $0650                   ; A850
    CMP #$90                    ; A853
    BCC B10D_A85A               ; A855
    .byte $4C,$BF,$A9
B10D_A85A:
    DEC $0630                   ; A85A
    LDX #$01                    ; A85D
B10D_A85F:
    LDA $08E0,X                 ; A85F
    CMP #$10                    ; A862
    BCS B10D_A88E               ; A864
    LDA $0630,X                 ; A866
    CMP $095A                   ; A869
    BCC B10D_A88E               ; A86C
    LDA $0630,X                 ; A86E
    CMP $095B                   ; A871
    BCS B10D_A88E               ; A874
    LDA $0650,X                 ; A876
    CMP $095C                   ; A879
    BCC B10D_A88E               ; A87C
    BEQ B10D_A88E               ; A87E
    LDA $0650,X                 ; A880
    CMP $095D                   ; A883
    BCS B10D_A88E               ; A886
    INC $0630                   ; A888
    JMP B10D_A9BF               ; A88B
B10D_A88E:
    INX                         ; A88E
    STX $06B7                   ; A88F
    LDA $06B7                   ; A892
    CMP $06A1                   ; A895
    BCC B10D_A85F               ; A898
B10D_A89A:
    LDA PadHeld                 ; A89A
    AND #$01                    ; A89C
    BEQ B10D_A8F0               ; A89E
    LDA $0630                   ; A8A0
    CMP #$4C                    ; A8A3
    BCC B10D_A8AF               ; A8A5
    LDA #$4C                    ; A8A7
    STA $0630                   ; A8A9
    JMP B10D_A9BF               ; A8AC
B10D_A8AF:
    INC $0630                   ; A8AF
    LDX #$01                    ; A8B2
B10D_A8B4:
    LDA $08E0,X                 ; A8B4
    CMP #$10                    ; A8B7
    BCS B10D_A8E4               ; A8B9
    LDA $0630,X                 ; A8BB
    CMP $095A                   ; A8BE
    BCC B10D_A8E4               ; A8C1
    BEQ B10D_A8E4               ; A8C3
    LDA $0630,X                 ; A8C5
    CMP $095B                   ; A8C8
    BEQ B10D_A8CF               ; A8CB
    BCS B10D_A8E4               ; A8CD
B10D_A8CF:
    LDA $0650,X                 ; A8CF
    CMP $095C                   ; A8D2
    BCC B10D_A8E4               ; A8D5
    BEQ B10D_A8E4               ; A8D7
    CMP $095D                   ; A8D9
    BCS B10D_A8E4               ; A8DC
    DEC $0630                   ; A8DE
    JMP B10D_A9BF               ; A8E1
B10D_A8E4:
    INX                         ; A8E4
    STX $06B7                   ; A8E5
    LDA $06B7                   ; A8E8
    CMP $06A1                   ; A8EB
    BCC B10D_A8B4               ; A8EE
B10D_A8F0:
    LDA PadHeld                 ; A8F0
    AND #$08                    ; A8F2
    BEQ B10D_A958               ; A8F4
    LDA $0650                   ; A8F6
    CMP #$2C                    ; A8F9
    BEQ B10D_A8FF               ; A8FB
    BCS B10D_A907               ; A8FD
B10D_A8FF:
    LDA #$2C                    ; A8FF
    STA $0650                   ; A901
    JMP B10D_A9BF               ; A904
B10D_A907:
    LDA $0630                   ; A907
    CMP #$2F                    ; A90A
    BCS B10D_A918               ; A90C
    LDA $0650                   ; A90E
    CMP #$2F                    ; A911
    BCS B10D_A918               ; A913
    JMP B10D_A9BF               ; A915
B10D_A918:
    DEC $0650                   ; A918
    LDX #$01                    ; A91B
B10D_A91D:
    LDA $08E0,X                 ; A91D
    CMP #$10                    ; A920
    BCS B10D_A94C               ; A922
    LDA $0630,X                 ; A924
    CMP $095A                   ; A927
    BCC B10D_A94C               ; A92A
    BEQ B10D_A94C               ; A92C
    LDA $0630,X                 ; A92E
    CMP $095B                   ; A931
    BCS B10D_A94C               ; A934
    LDA $0650,X                 ; A936
    CMP $095C                   ; A939
    BCC B10D_A94C               ; A93C
    LDA $0650,X                 ; A93E
    CMP $095D                   ; A941
    BCS B10D_A94C               ; A944
    INC $0650                   ; A946
    JMP B10D_A9BF               ; A949
B10D_A94C:
    INX                         ; A94C
    STX $06B7                   ; A94D
    LDA $06B7                   ; A950
    CMP $06A1                   ; A953
    BCC B10D_A91D               ; A956
B10D_A958:
    LDA PadHeld                 ; A958
    AND #$04                    ; A95A
    BEQ B10D_A9BF               ; A95C
    LDA $0650                   ; A95E
    CMP #$94                    ; A961
    BCC B10D_A96D               ; A963
    LDA #$94                    ; A965
    STA $0650                   ; A967
    JMP B10D_A9BF               ; A96A
B10D_A96D:
    LDA $0630                   ; A96D
    CMP #$2F                    ; A970
    BCS B10D_A97E               ; A972
    LDA $0650                   ; A974
    CMP #$90                    ; A977
    BCC B10D_A97E               ; A979
    JMP B10D_A9BF               ; A97B
B10D_A97E:
    INC $0650                   ; A97E
    LDX #$01                    ; A981
B10D_A983:
    LDA $08E0,X                 ; A983
    CMP #$10                    ; A986
    BCS B10D_A9B3               ; A988
    LDA $0630,X                 ; A98A
    CMP $095A                   ; A98D
    BCC B10D_A9B3               ; A990
    BEQ B10D_A9B3               ; A992
    LDA $0630,X                 ; A994
    CMP $095B                   ; A997
    BCS B10D_A9B3               ; A99A
    LDA $0650,X                 ; A99C
    CMP $095C                   ; A99F
    BCC B10D_A9B3               ; A9A2
    BEQ B10D_A9B3               ; A9A4
    CMP $095D                   ; A9A6
    BEQ B10D_A9AD               ; A9A9
    BCS B10D_A9B3               ; A9AB
B10D_A9AD:
    DEC $0650                   ; A9AD
    JMP B10D_A9BF               ; A9B0
B10D_A9B3:
    INX                         ; A9B3
    STX $06B7                   ; A9B4
    LDA $06B7                   ; A9B7
    CMP $06A1                   ; A9BA
    BCC B10D_A983               ; A9BD
B10D_A9BF:
    LDA #$00                    ; A9BF
    STA $069A                   ; A9C1
    JSR JmpClrACTFun            ; A9C4
    LDA $09E0                   ; A9C7
    CMP #$01                    ; A9CA
    BEQ B10D_A9E2               ; A9CC
    LDA #$00                    ; A9CE
    STA $AD                     ; A9D0
    LDY $0A10                   ; A9D2
    LDA LD02C,Y                 ; A9D5
    LDX #$50                    ; A9D8
    LDY #$DC                    ; A9DA
    JSR DrawSpriteAt            ; A9DC
    JMP B10D_A9E2               ; A9DF
B10D_A9E2:
    LDA $09E0                   ; A9E2
    CMP #$01                    ; A9E5
    BEQ B10D_AA1A               ; A9E7
    LDA LD00E                   ; A9E9
    LDX #$5D                    ; A9EC
    LDY #$CC                    ; A9EE
    JSR DrawSpriteAt            ; A9F0
    LDA LD00E                   ; A9F3
    LDX #$55                    ; A9F6
    LDY #$CC                    ; A9F8
    JSR DrawSpriteAt            ; A9FA
    LDY $09E9                   ; A9FD
    LDA LD00E,Y                 ; AA00
    LDX #$4D                    ; AA03
    LDY #$CC                    ; AA05
    JSR DrawSpriteAt            ; AA07
    LDY $09EA                   ; AA0A
    LDA LD00E,Y                 ; AA0D
    LDX #$45                    ; AA10
    LDY #$CC                    ; AA12
    JSR DrawSpriteAt            ; AA14
    JMP B10D_AA34               ; AA17
B10D_AA1A:
    LDY $09E5                   ; AA1A
    LDA LD00E,Y                 ; AA1D
    LDX #$4D                    ; AA20
    LDY #$CC                    ; AA22
    JSR DrawSpriteAt            ; AA24
    LDY $09E6                   ; AA27
    LDA LD00E                   ; AA2A
    LDX #$45                    ; AA2D
    LDY #$CC                    ; AA2F
    JSR DrawSpriteAt            ; AA31
B10D_AA34:
    LDY $09C2                   ; AA34
    LDA LD254,Y                 ; AA37
    STA $AD                     ; AA3A
    LDA LD018,Y                 ; AA3C
    LDX #$33                    ; AA3F
    LDY #$D4                    ; AA41
    JSR DrawSpriteAt            ; AA43
B10D_AA46:
    LDX $069A                   ; AA46
    LDA $08E0,X                 ; AA49
    CMP #$70                    ; AA4C
    BCS B10D_AA93               ; AA4E
    LDA $0630,X                 ; AA50
    STA $06CD                   ; AA53
    LDA $0650,X                 ; AA56
    STA $06CF                   ; AA59
    LDA LD254,X                 ; AA5C
    STA $AD                     ; AA5F
    LDA $0930,X                 ; AA61
    CLC                         ; AA64
    ADC $0940,X                 ; AA65
    STA $06F2                   ; AA68
    STX $092C                   ; AA6B
    STX $0951                   ; AA6E
    CLC                         ; AA71
    ROL $092C                   ; AA72
    LDX $092C                   ; AA75
    LDA LD264,X                 ; AA78
    STA $04                     ; AA7B
    LDA LD264+1,X               ; AA7D
    STA $05                     ; AA80
    LDX $0951                   ; AA82
    LDY $06F2                   ; AA85
    LDA ($04),Y                 ; AA88
    LDX $06CD                   ; AA8A
    LDY $06CF                   ; AA8D
    JSR DrawSpriteAt            ; AA90
B10D_AA93:
    INC $069A                   ; AA93
    LDA $069A                   ; AA96
    CMP $06A1                   ; AA99
    BCC B10D_AA46               ; AA9C
    JSR EndFrame                ; AA9E
    JMP PlaceCueBallLoop        ; AAA1
EvaluateShot:
; after the balls stop (and at the start of a game): cue ball ($080F) and last ball ($08E9) pocketed tests, player change $09E3, score digits, foul count $0A10 (12: ShowGameOverScreen), ShowRoundTally, ShowVictoryBlock0400/0440, RespotBallsAndPlaceCue or the next aim
    JSR EndFrame                ; AAA4
    LDA $09E0                   ; AAA7
    CMP #$01                    ; AAAA
    BEQ B10D_AAB1               ; AAAC
    JMP B10D_AB36               ; AAAE
B10D_AAB1:
    LDA $09E7                   ; AAB1
    CMP #$01                    ; AAB4
    BNE B10D_AAC2               ; AAB6
    LDA #$00                    ; AAB8
    STA $09E7                   ; AABA
    LDA #$FF                    ; AABD
    STA $09ED                   ; AABF
B10D_AAC2:
    LDA $080F                   ; AAC2
    CMP #$70                    ; AAC5
    BCC B10D_AAD3               ; AAC7
    LDA $09ED                   ; AAC9
    CMP #$FF                    ; AACC
    BNE B10D_AAD3               ; AACE
    INC $06DF                   ; AAD0
B10D_AAD3:
    LDA $08E9                   ; AAD3
    CMP #$70                    ; AAD6
    BCC B10D_AB18               ; AAD8
    LDA $09ED                   ; AADA
    CMP #$FF                    ; AADD
    BEQ B10D_AAF7               ; AADF
    LDA $06DF                   ; AAE1
    CMP #$02                    ; AAE4
    BCC B10D_AAF7               ; AAE6
    INC $09E3                   ; AAE8
    LDA $09E3                   ; AAEB
    CMP #$02                    ; AAEE
    BNE B10D_AAF7               ; AAF0
    LDA #$00                    ; AAF2
    STA $09E3                   ; AAF4
B10D_AAF7:
    LDA $06DF                   ; AAF7
    CMP #$02                    ; AAFA
    BCC B10D_AB0B               ; AAFC
    LDA $09E3                   ; AAFE
    CMP #$00                    ; AB01
    BEQ B10D_AB08               ; AB03
    JMP ShowVictoryBlock0440    ; AB05
B10D_AB08:
    JMP ShowVictoryBlock0400    ; AB08
B10D_AB0B:
    LDA $09E3                   ; AB0B
    CMP #$00                    ; AB0E
    BEQ B10D_AB15               ; AB10
    JMP ShowVictoryBlock0400    ; AB12
B10D_AB15:
    JMP ShowVictoryBlock0440    ; AB15
B10D_AB18:
    LDA #$FF                    ; AB18
    STA $09EC                   ; AB1A
    LDA $09ED                   ; AB1D
    CMP #$FF                    ; AB20
    BNE B10D_AB36               ; AB22
    INC $09E3                   ; AB24
    LDA $09E3                   ; AB27
    CMP #$02                    ; AB2A
    BNE B10D_AB33               ; AB2C
    LDA #$00                    ; AB2E
    STA $09E3                   ; AB30
B10D_AB33:
    JMP RespotBallsAndPlaceCue  ; AB33
B10D_AB36:
    LDX #$00                    ; AB36
    LDA $080F                   ; AB38
    CMP #$70                    ; AB3B
    BCC B10D_AB62               ; AB3D
    INC $06DF                   ; AB3F
    LDA $06DF                   ; AB42
    CMP #$02                    ; AB45
    BCS B10D_AB62               ; AB47
    INC $09E9                   ; AB49
    LDA $09E9                   ; AB4C
    CMP #$0A                    ; AB4F
    BCC B10D_AB5F               ; AB51
    LDA $09E9                   ; AB53
    SEC                         ; AB56
    SBC #$0A                    ; AB57
    STA $09E9                   ; AB59
    INC $09EA                   ; AB5C
B10D_AB5F:
    JMP ShowRoundTally          ; AB5F
B10D_AB62:
    LDA $09E0                   ; AB62
    CMP #$01                    ; AB65
    BEQ B10D_AB6C               ; AB67
    JMP B10D_AC29               ; AB69
B10D_AB6C:
    LDA $080F                   ; AB6C
    CMP #$70                    ; AB6F
    BCC B10D_AB85               ; AB71
    INC $09E3                   ; AB73
    LDA $09E3                   ; AB76
    CMP #$02                    ; AB79
    BCC B10D_AB82               ; AB7B
    LDA #$00                    ; AB7D
    STA $09E3                   ; AB7F
B10D_AB82:
    JMP RespotBallsAndPlaceCue  ; AB82
B10D_AB85:
    LDA $06DF                   ; AB85
    CMP $06C7                   ; AB88
    BCC B10D_ABE8               ; AB8B
    INC $09E3                   ; AB8D
    LDA $09E3                   ; AB90
    CMP #$02                    ; AB93
    BCC B10D_AB9C               ; AB95
    LDA #$00                    ; AB97
    STA $09E3                   ; AB99
B10D_AB9C:
    LDA $09E3                   ; AB9C
    CMP #$00                    ; AB9F
    BEQ B10D_ABC7               ; ABA1
    JSR EndFrame                ; ABA3
    LDA #$8E                    ; ABA6
    STA $04                     ; ABA8
    LDA #$05                    ; ABAA
    STA $05                     ; ABAC
    LDA #$02                    ; ABAE
    STA $02                     ; ABB0
    LDA #$03                    ; ABB2
    STA $03                     ; ABB4
    LDA #$02                    ; ABB6
    STA $06                     ; ABB8
    LDA #$02                    ; ABBA
    STA $07                     ; ABBC
    JSR QueueScreenBlock        ; ABBE
    JSR EndFrame                ; ABC1
    JMP B10D_ACE8               ; ABC4
B10D_ABC7:
    LDA #$80                    ; ABC7
    STA $04                     ; ABC9
    LDA #$05                    ; ABCB
    STA $05                     ; ABCD
    LDA #$02                    ; ABCF
    STA $02                     ; ABD1
    LDA #$03                    ; ABD3
    STA $03                     ; ABD5
    LDA #$02                    ; ABD7
    STA $06                     ; ABD9
    LDA #$02                    ; ABDB
    STA $07                     ; ABDD
    JSR QueueScreenBlock        ; ABDF
    JSR EndFrame                ; ABE2
    JMP B10D_ACE8               ; ABE5
B10D_ABE8:
    LDA $08E9                   ; ABE8
    CMP #$70                    ; ABEB
    BCC B10D_AC26               ; ABED
    LDA $09ED                   ; ABEF
    CMP #$FF                    ; ABF2
    BEQ B10D_AC05               ; ABF4
    INC $09E3                   ; ABF6
    LDA $09E3                   ; ABF9
    CMP #$02                    ; ABFC
    BNE B10D_AC05               ; ABFE
    LDA #$00                    ; AC00
    STA $09E3                   ; AC02
B10D_AC05:
    LDA $06DF                   ; AC05
    CMP #$02                    ; AC08
    BCC B10D_AC19               ; AC0A
    LDA $09E3                   ; AC0C
    CMP #$00                    ; AC0F
    BEQ B10D_AC16               ; AC11
    JMP ShowVictoryBlock0440    ; AC13
B10D_AC16:
    JMP ShowVictoryBlock0400    ; AC16
B10D_AC19:
    LDA $09E3                   ; AC19
    CMP #$00                    ; AC1C
    BEQ B10D_AC23               ; AC1E
    JMP ShowVictoryBlock0400    ; AC20
B10D_AC23:
    JMP ShowVictoryBlock0440    ; AC23
B10D_AC26:
    JMP B10D_ACE8               ; AC26
B10D_AC29:
    LDA $09E7                   ; AC29
    CMP #$00                    ; AC2C
    BEQ B10D_AC3D               ; AC2E
    INC $0A10                   ; AC30
    LDA $0A10                   ; AC33
    CMP #$0C                    ; AC36
    BCC B10D_AC3D               ; AC38
    JMP ShowGameOverScreen      ; AC3A
B10D_AC3D:
    LDA $06DF                   ; AC3D
    CMP $06C7                   ; AC40
    BCC B10D_AC70               ; AC43
    LDA $06C6                   ; AC45
    CMP #$00                    ; AC48
    BEQ B10D_AC51               ; AC4A
    LDA #$00                    ; AC4C
    STA $06C6                   ; AC4E
B10D_AC51:
    LDA $0A30                   ; AC51
    CMP #$00                    ; AC54
    BEQ B10D_AC60               ; AC56
    LDA #$00                    ; AC58
    STA $0A30                   ; AC5A
    INC $0A31                   ; AC5D
B10D_AC60:
    INC $0A10                   ; AC60
    LDA $0A10                   ; AC63
    CMP #$0C                    ; AC66
    BCC B10D_AC6D               ; AC68
    JMP ShowGameOverScreen      ; AC6A
B10D_AC6D:
    JMP B10D_AC97               ; AC6D
B10D_AC70:
    LDA $06C7                   ; AC70
    SEC                         ; AC73
    SBC $06DF                   ; AC74
    STA $06C3                   ; AC77
B10D_AC7A:
    INC $09E9                   ; AC7A
    LDA $09E9                   ; AC7D
    CMP #$0A                    ; AC80
    BCC B10D_AC8C               ; AC82
    LDA #$00                    ; AC84
    STA $09E9                   ; AC86
    INC $09EA                   ; AC89
B10D_AC8C:
    LDA $06C6                   ; AC8C
    INC $06C6                   ; AC8F
    DEC $06C3                   ; AC92
    BNE B10D_AC7A               ; AC95
B10D_AC97:
    LDA $080F                   ; AC97
    CMP #$70                    ; AC9A
    BCC StartAiming             ; AC9C
    LDA #$4B                    ; AC9E
    STA $06DC                   ; ACA0
    LDA #$60                    ; ACA3
    STA $06DD                   ; ACA5
    LDA #$00                    ; ACA8
    STA $0930                   ; ACAA
    STA $0940                   ; ACAD
    INC $0A10                   ; ACB0
    INC $0A10                   ; ACB3
    LDA $09E7                   ; ACB6
    CMP #$00                    ; ACB9
    BEQ B10D_ACC6               ; ACBB
    DEC $0A10                   ; ACBD
    DEC $0A10                   ; ACC0
    JMP B10D_ACD1               ; ACC3
B10D_ACC6:
    LDA $06DF                   ; ACC6
    CMP $06C7                   ; ACC9
    BCC B10D_ACD1               ; ACCC
    DEC $0A10                   ; ACCE
B10D_ACD1:
    LDA $0A10                   ; ACD1
    CMP #$0C                    ; ACD4
    BCC B10D_ACDB               ; ACD6
    JMP ShowGameOverScreen      ; ACD8
B10D_ACDB:
    JMP RespotBallsAndPlaceCue  ; ACDB
StartAiming:
; $06DF below 2: ShowRoundTally; else the next ball $09C2 = lowest ball still on the table, $08B0 cleared, aim origin $06A4/$06A6 = cue ball, then AimLoop
    LDA $06DF                   ; ACDE
    CMP #$02                    ; ACE1
    BCS B10D_ACE8               ; ACE3
    JMP ShowRoundTally          ; ACE5
B10D_ACE8:
    LDX #$01                    ; ACE8
B10D_ACEA:
    LDA $08E0,X                 ; ACEA
    CMP #$70                    ; ACED
    BCS B10D_ACF7               ; ACEF
    STX $09C2                   ; ACF1
    JMP B10D_ACFB               ; ACF4
B10D_ACF7:
    INX                         ; ACF7
    JMP B10D_ACEA               ; ACF8
B10D_ACFB:
    LDA $06DF                   ; ACFB
    STA $06C7                   ; ACFE
B10D_AD01:
    LDA #$00                    ; AD01
    STA $08B0,X                 ; AD03
    INX                         ; AD06
    STX $06F2                   ; AD07
    LDA $06F2                   ; AD0A
    CMP $06A1                   ; AD0D
    BNE B10D_AD01               ; AD10
    LDA $0630                   ; AD12
    STA $06A4                   ; AD15
    STA $06AB                   ; AD18
    LDA $0650                   ; AD1B
    STA $06A6                   ; AD1E
    STA $06AD                   ; AD21
    LDA #$00                    ; AD24
    STA $06F6                   ; AD26
    STA $06F5                   ; AD29
AimLoop:
; per frame: Left/Right (pressed) and Up/Down (held) turn the aim angle $06A2; the dotted aim line (sprite $3F) is traced from the cue ball until a ball or cushion; two-player clock $09E4-$09E6; B shows the ball numbers; A goes to the power meter
    LDA $06F6                   ; AD2C
    STA $06F4                   ; AD2F
    LDA $06F5                   ; AD32
    STA $06F3                   ; AD35
    LDA #$05                    ; AD38
    STA $06F7                   ; AD3A
    LDA $06AB                   ; AD3D
    STA $06A4                   ; AD40
    LDA $06AD                   ; AD43
    STA $06A6                   ; AD46
    LDA #$00                    ; AD49
    STA $06A3                   ; AD4B
    STA $06A5                   ; AD4E
    LDA #$00                    ; AD51
    STA $06F8                   ; AD53
    INC $06F9                   ; AD56
    LDA $06F9                   ; AD59
    CMP #$03                    ; AD5C
    BEQ B10D_AD63               ; AD5E
    JMP B10D_AD68               ; AD60
B10D_AD63:
    LDA #$00                    ; AD63
    STA $06F9                   ; AD65
B10D_AD68:
    JSR JmpReadPadsTwice        ; AD68
    LDA PadPressed              ; AD6B
    AND #$02                    ; AD6D
    BNE B10D_AD74               ; AD6F
    JMP B10D_AD7A               ; AD71
B10D_AD74:
    INC $06A2                   ; AD74
    JMP B10D_ADAD               ; AD77
B10D_AD7A:
    LDA PadPressed              ; AD7A
    AND #$01                    ; AD7C
    BNE B10D_AD83               ; AD7E
    JMP B10D_AD89               ; AD80
B10D_AD83:
    DEC $06A2                   ; AD83
    JMP B10D_ADAD               ; AD86
B10D_AD89:
    LDA PadHeld                 ; AD89
    AND #$08                    ; AD8B
    BNE B10D_AD92               ; AD8D
    JMP B10D_AD9B               ; AD8F
B10D_AD92:
    INC $06A2                   ; AD92
    INC $06A2                   ; AD95
    JMP B10D_ADAD               ; AD98
B10D_AD9B:
    LDA PadHeld                 ; AD9B
    AND #$04                    ; AD9D
    BNE B10D_ADA4               ; AD9F
    JMP B10D_ADAD               ; ADA1
B10D_ADA4:
    DEC $06A2                   ; ADA4
    DEC $06A2                   ; ADA7
    JMP B10D_ADAD               ; ADAA
B10D_ADAD:
    LDA $06A2                   ; ADAD
    BMI B10D_ADD7               ; ADB0
    CLC                         ; ADB2
    ADC $06A2                   ; ADB3
    STA $06F1                   ; ADB6
    LDY $06F1                   ; ADB9
    LDA LE001,Y                 ; ADBC
    STA $0820                   ; ADBF
    LDA LE002,Y                 ; ADC2
    STA $06F4                   ; ADC5
    LDA LE201,Y                 ; ADC8
    STA $0830                   ; ADCB
    LDA LE202,Y                 ; ADCE
    STA $06F3                   ; ADD1
    JMP B10D_ADF9               ; ADD4
B10D_ADD7:
    CLC                         ; ADD7
    ADC $06A2                   ; ADD8
    STA $06F1                   ; ADDB
    LDY $06F1                   ; ADDE
    LDA LE101,Y                 ; ADE1
    STA $0820                   ; ADE4
    LDA LE102,Y                 ; ADE7
    STA $06F4                   ; ADEA
    LDA LE301,Y                 ; ADED
    STA $0830                   ; ADF0
    LDA LE302,Y                 ; ADF3
    STA $06F3                   ; ADF6
B10D_ADF9:
    LDA $06F4                   ; ADF9
    BPL B10D_AE06               ; ADFC
    LDA $0820                   ; ADFE
    EOR #$FF                    ; AE01
    STA $0820                   ; AE03
B10D_AE06:
    LDA $06F3                   ; AE06
    BPL B10D_AE13               ; AE09
    LDA $0830                   ; AE0B
    EOR #$FF                    ; AE0E
    STA $0830                   ; AE10
B10D_AE13:
    LDA $0830                   ; AE13
    STA $06A7                   ; AE16
    LDA $0820                   ; AE19
    STA $06A9                   ; AE1C
    LDA #$00                    ; AE1F
    STA $06A8                   ; AE21
    STA $06AA                   ; AE24
    LDA $06F4                   ; AE27
    STA $06F6                   ; AE2A
    LDA $06F3                   ; AE2D
    STA $06F5                   ; AE30
    JSR JmpClrACTFun            ; AE33
    LDA $09E0                   ; AE36
    CMP #$01                    ; AE39
    BEQ B10D_AE51               ; AE3B
    LDA #$00                    ; AE3D
    STA $AD                     ; AE3F
    LDY $0A10                   ; AE41
    LDA LD02C,Y                 ; AE44
    LDX #$50                    ; AE47
    LDY #$DC                    ; AE49
    JSR DrawSpriteAt            ; AE4B
    JMP B10D_AE51               ; AE4E
B10D_AE51:
    LDX $0928                   ; AE51
    LDA LD028,X                 ; AE54
    LDX $09C4                   ; AE57
    LDY #$BF                    ; AE5A
    JSR DrawSpriteAt            ; AE5C
    LDA $09E0                   ; AE5F
    CMP #$01                    ; AE62
    BEQ B10D_AE97               ; AE64
    LDA LD00E                   ; AE66
    LDX #$5D                    ; AE69
    LDY #$CC                    ; AE6B
    JSR DrawSpriteAt            ; AE6D
    LDA LD00E                   ; AE70
    LDX #$55                    ; AE73
    LDY #$CC                    ; AE75
    JSR DrawSpriteAt            ; AE77
    LDY $09E9                   ; AE7A
    LDA LD00E,Y                 ; AE7D
    LDX #$4D                    ; AE80
    LDY #$CC                    ; AE82
    JSR DrawSpriteAt            ; AE84
    LDY $09EA                   ; AE87
    LDA LD00E,Y                 ; AE8A
    LDX #$45                    ; AE8D
    LDY #$CC                    ; AE8F
    JSR DrawSpriteAt            ; AE91
    JMP B10D_AEB1               ; AE94
B10D_AE97:
    LDY $09E5                   ; AE97
    LDA LD00E,Y                 ; AE9A
    LDX #$4D                    ; AE9D
    LDY #$CC                    ; AE9F
    JSR DrawSpriteAt            ; AEA1
    LDY $09E6                   ; AEA4
    LDA LD00E,Y                 ; AEA7
    LDX #$45                    ; AEAA
    LDY #$CC                    ; AEAC
    JSR DrawSpriteAt            ; AEAE
B10D_AEB1:
    LDY $09C2                   ; AEB1
    LDA LD254,Y                 ; AEB4
    STA $AD                     ; AEB7
    LDA LD018,Y                 ; AEB9
    LDX #$33                    ; AEBC
    LDY #$D4                    ; AEBE
    JSR DrawSpriteAt            ; AEC0
    LDA #$00                    ; AEC3
    STA $06FA                   ; AEC5
B10D_AEC8:
    LDX $06FA                   ; AEC8
    LDA $08E0,X                 ; AECB
    CMP #$70                    ; AECE
    BCS B10D_AF15               ; AED0
    LDA $0630,X                 ; AED2
    STA $06CD                   ; AED5
    LDA $0650,X                 ; AED8
    STA $06CF                   ; AEDB
    LDA LD254,X                 ; AEDE
    STA $AD                     ; AEE1
    LDA $0930,X                 ; AEE3
    CLC                         ; AEE6
    ADC $0940,X                 ; AEE7
    STA $06F2                   ; AEEA
    STX $092C                   ; AEED
    STX $0951                   ; AEF0
    CLC                         ; AEF3
    ROL $092C                   ; AEF4
    LDX $092C                   ; AEF7
    LDA LD264,X                 ; AEFA
    STA $04                     ; AEFD
    LDA LD264+1,X               ; AEFF
    STA $05                     ; AF02
    LDX $0951                   ; AF04
    LDY $06F2                   ; AF07
    LDA ($04),Y                 ; AF0A
    LDX $06CD                   ; AF0C
    LDY $06CF                   ; AF0F
    JSR DrawSpriteAt            ; AF12
B10D_AF15:
    INC $06FA                   ; AF15
    LDA $06FA                   ; AF18
    CMP $06A1                   ; AF1B
    BCC B10D_AEC8               ; AF1E
B10D_AF20:
    LDA $06F3                   ; AF20
    BMI B10D_AF3B               ; AF23
    LDA $06A3                   ; AF25
    CLC                         ; AF28
    ADC $06A7                   ; AF29
    STA $06A3                   ; AF2C
    LDA $06A4                   ; AF2F
    ADC $06A8                   ; AF32
    STA $06A4                   ; AF35
    JMP B10D_AF4E               ; AF38
B10D_AF3B:
    LDA $06A3                   ; AF3B
    SEC                         ; AF3E
    SBC $06A7                   ; AF3F
    STA $06A3                   ; AF42
    LDA $06A4                   ; AF45
    SBC $06A8                   ; AF48
    STA $06A4                   ; AF4B
B10D_AF4E:
    LDA $06F4                   ; AF4E
    BMI B10D_AF69               ; AF51
    LDA $06A5                   ; AF53
    CLC                         ; AF56
    ADC $06A9                   ; AF57
    STA $06A5                   ; AF5A
    LDA $06A6                   ; AF5D
    ADC $06AA                   ; AF60
    STA $06A6                   ; AF63
    JMP B10D_AF7C               ; AF66
B10D_AF69:
    LDA $06A5                   ; AF69
    SEC                         ; AF6C
    SBC $06A9                   ; AF6D
    STA $06A5                   ; AF70
    LDA $06A6                   ; AF73
    SBC $06AA                   ; AF76
    STA $06A6                   ; AF79
B10D_AF7C:
    LDY #$00                    ; AF7C
B10D_AF7E:
    LDA $06A4                   ; AF7E
    CMP LD051,Y                 ; AF81
    BCC B10D_AF89               ; AF84
    JMP B10D_AFB0               ; AF86
B10D_AF89:
    CMP LD052,Y                 ; AF89
    BCS B10D_AF91               ; AF8C
    JMP B10D_AFB0               ; AF8E
B10D_AF91:
    LDA $06A6                   ; AF91
    CMP LD05D,Y                 ; AF94
    BCC B10D_AF9E               ; AF97
    BEQ B10D_AF9E               ; AF99
    JMP B10D_AFB0               ; AF9B
B10D_AF9E:
    CMP LD05E,Y                 ; AF9E
    BCS B10D_AFA8               ; AFA1
    BEQ B10D_AFA8               ; AFA3
    JMP B10D_AFB0               ; AFA5
B10D_AFA8:
    LDA #$00                    ; AFA8
    STA $06FB                   ; AFAA
    JMP B10D_B07D               ; AFAD
B10D_AFB0:
    INY                         ; AFB0
    INY                         ; AFB1
    STY $06F2                   ; AFB2
    LDA $06F2                   ; AFB5
    CMP #$0C                    ; AFB8
    BCS B10D_AFBF               ; AFBA
    JMP B10D_AF7E               ; AFBC
B10D_AFBF:
    LDA $06A4                   ; AFBF
    CMP #$28                    ; AFC2
    BCS B10D_AFDB               ; AFC4
    LDA $06F3                   ; AFC6
    BMI B10D_AFD3               ; AFC9
    LDA #$FF                    ; AFCB
    STA $06F3                   ; AFCD
    JMP B10D_B02C               ; AFD0
B10D_AFD3:
    LDA #$00                    ; AFD3
    STA $06F3                   ; AFD5
    JMP B10D_B02C               ; AFD8
B10D_AFDB:
    LDA $06A4                   ; AFDB
    CMP #$D7                    ; AFDE
    BCC B10D_AFF7               ; AFE0
    LDA $06F3                   ; AFE2
    BMI B10D_AFEF               ; AFE5
    LDA #$FF                    ; AFE7
    STA $06F3                   ; AFE9
    JMP B10D_B02C               ; AFEC
B10D_AFEF:
    LDA #$00                    ; AFEF
    STA $06F3                   ; AFF1
    JMP B10D_B02C               ; AFF4
B10D_AFF7:
    LDA $06A6                   ; AFF7
    CMP #$28                    ; AFFA
    BCS B10D_B013               ; AFFC
    LDA $06F4                   ; AFFE
    BMI B10D_B00B               ; B001
    LDA #$FF                    ; B003
    STA $06F4                   ; B005
    JMP B10D_B02C               ; B008
B10D_B00B:
    LDA #$00                    ; B00B
    STA $06F4                   ; B00D
    JMP B10D_B02C               ; B010
B10D_B013:
    LDA $06A6                   ; B013
    CMP #$97                    ; B016
    BCC B10D_B02C               ; B018
    LDA $06F4                   ; B01A
    BMI B10D_B027               ; B01D
    LDA #$FF                    ; B01F
    STA $06F4                   ; B021
    JMP B10D_B02C               ; B024
B10D_B027:
    LDA #$00                    ; B027
    STA $06F4                   ; B029
B10D_B02C:
    INC $06FB                   ; B02C
    LDA $06FB                   ; B02F
    CMP #$0D                    ; B032
    BEQ B10D_B039               ; B034
    JMP B10D_AF20               ; B036
B10D_B039:
    LDA #$00                    ; B039
    STA $06FB                   ; B03B
    LDA $06F8                   ; B03E
    CMP $06F9                   ; B041
    BEQ B10D_B05B               ; B044
    INC $06F8                   ; B046
    LDA $06F8                   ; B049
    CMP #$03                    ; B04C
    BEQ B10D_B053               ; B04E
    JMP B10D_AF20               ; B050
B10D_B053:
    LDA #$00                    ; B053
    STA $06F8                   ; B055
    JMP B10D_AF20               ; B058
B10D_B05B:
    INC $06F8                   ; B05B
    LDA $06F8                   ; B05E
    CMP #$03                    ; B061
    BNE B10D_B06A               ; B063
    LDA #$00                    ; B065
    STA $06F8                   ; B067
B10D_B06A:
    DEC $06F7                   ; B06A
    BEQ B10D_B083               ; B06D
    LDA #$3F                    ; B06F
    LDX $06A4                   ; B071
    LDY $06A6                   ; B074
    JSR DrawSpriteAt            ; B077
    JMP B10D_AF20               ; B07A
B10D_B07D:
    JSR EndFrame                ; B07D
    JSR EndFrame                ; B080
B10D_B083:
    LDA $09E0                   ; B083
    CMP #$01                    ; B086
    BNE B10D_B0CC               ; B088
    INC $09E4                   ; B08A
    LDA $09E4                   ; B08D
    CMP #$18                    ; B090
    BCC B10D_B0CC               ; B092
    LDA #$00                    ; B094
    STA $09E4                   ; B096
    INC $09E5                   ; B099
    LDA $09E5                   ; B09C
    CMP #$0A                    ; B09F
    BCC B10D_B0CC               ; B0A1
    LDA #$00                    ; B0A3
    STA $09E5                   ; B0A5
    INC $09E6                   ; B0A8
    LDA $09E6                   ; B0AB
    CMP #$06                    ; B0AE
    BCC B10D_B0CC               ; B0B0
    LDA #$00                    ; B0B2
    STA $09E6                   ; B0B4
    INC $09E3                   ; B0B7
    LDA $09E3                   ; B0BA
    CMP #$02                    ; B0BD
    BNE B10D_B0C6               ; B0BF
    LDA #$00                    ; B0C1
    STA $09E3                   ; B0C3
B10D_B0C6:
    JMP RespotBallsAndPlaceCue  ; B0C6
    .byte $4C,$A4,$AA
B10D_B0CC:
    LDA PadPressed              ; B0CC
    AND #$80                    ; B0CE
    BEQ B10D_B0D5               ; B0D0
    JMP B10D_B164               ; B0D2
B10D_B0D5:
    LDA PadPressed              ; B0D5
    AND #$40                    ; B0D7
    BNE B10D_B102               ; B0D9
    LDA $09E0                   ; B0DB
    CMP #$00                    ; B0DE
    BEQ B10D_B0FC               ; B0E0
    LDY $09E5                   ; B0E2
    LDA LD00E,Y                 ; B0E5
    LDX #$4D                    ; B0E8
    LDY #$CC                    ; B0EA
    JSR DrawSpriteAt            ; B0EC
    LDY $09E6                   ; B0EF
    LDA LD00E,Y                 ; B0F2
    LDX #$45                    ; B0F5
    LDY #$CC                    ; B0F7
    JSR DrawSpriteAt            ; B0F9
B10D_B0FC:
    JSR EndFrame                ; B0FC
    JMP AimLoop                 ; B0FF
B10D_B102:
    JSR JmpClrACTFun            ; B102
    LDA #$00                    ; B105
    STA $06FA                   ; B107
B10D_B10A:
    LDX $06FA                   ; B10A
    LDA $08E0,X                 ; B10D
    CMP #$70                    ; B110
    BCS B10D_B12C               ; B112
    LDA $0630,X                 ; B114
    STA $06CD                   ; B117
    LDA $0650,X                 ; B11A
    STA $06CF                   ; B11D
    LDA LD038,X                 ; B120
    LDX $06CD                   ; B123
    LDY $06CF                   ; B126
    JSR DrawSpriteAt            ; B129
B10D_B12C:
    INC $06FA                   ; B12C
    LDA $06FA                   ; B12F
    CMP $06A1                   ; B132
    BCC B10D_B10A               ; B135
    LDA $09E0                   ; B137
    CMP #$01                    ; B13A
    BEQ B10D_B152               ; B13C
    LDA #$00                    ; B13E
    STA $AD                     ; B140
    LDY $0A10                   ; B142
    LDA LD02C,Y                 ; B145
    LDX #$50                    ; B148
    LDY #$DC                    ; B14A
    JSR DrawSpriteAt            ; B14C
    JMP B10D_B152               ; B14F
B10D_B152:
    JSR EndFrame                ; B152
    JSR JmpReadPadsTwice        ; B155
    LDA PadPressed              ; B158
    AND #$40                    ; B15A
    BEQ B10D_B161               ; B15C
    JMP B10D_B0FC               ; B15E
B10D_B161:
    JMP B10D_B102               ; B161
B10D_B164:
    LDA $06A2                   ; B164
    CMP #$F0                    ; B167
    BCC B10D_B16E               ; B169
    JMP B10D_B172               ; B16B
B10D_B16E:
    CMP #$10                    ; B16E
    BCS B10D_B17A               ; B170
B10D_B172:
    LDA #$00                    ; B172
    STA $0930                   ; B174
    JMP B10D_B1C7               ; B177
B10D_B17A:
    CMP #$30                    ; B17A
    BCS B10D_B186               ; B17C
    LDA #$08                    ; B17E
    STA $0930                   ; B180
    JMP B10D_B1C7               ; B183
B10D_B186:
    CMP #$50                    ; B186
    BCS B10D_B192               ; B188
    LDA #$10                    ; B18A
    STA $0930                   ; B18C
    JMP B10D_B1C7               ; B18F
B10D_B192:
    CMP #$70                    ; B192
    BCS B10D_B19E               ; B194
    LDA #$18                    ; B196
    STA $0930                   ; B198
    JMP B10D_B1C7               ; B19B
B10D_B19E:
    CMP #$90                    ; B19E
    BCS B10D_B1AA               ; B1A0
    LDA #$20                    ; B1A2
    STA $0930                   ; B1A4
    JMP B10D_B1C7               ; B1A7
B10D_B1AA:
    CMP #$B0                    ; B1AA
    BCS B10D_B1B6               ; B1AC
    LDA #$28                    ; B1AE
    STA $0930                   ; B1B0
    JMP B10D_B1C7               ; B1B3
B10D_B1B6:
    CMP #$D0                    ; B1B6
    BCS B10D_B1C2               ; B1B8
    LDA #$30                    ; B1BA
    STA $0930                   ; B1BC
    JMP B10D_B1C7               ; B1BF
B10D_B1C2:
    LDA #$38                    ; B1C2
    STA $0930                   ; B1C4
B10D_B1C7:
    LDA $09E0                   ; B1C7
    CMP #$01                    ; B1CA
    BNE B10D_B1D8               ; B1CC
    LDA $09E3                   ; B1CE
    CMP #$00                    ; B1D1
    BEQ B10D_B1D8               ; B1D3
    JMP B10D_B253               ; B1D5
B10D_B1D8:
    JSR EndFrame                ; B1D8
    LDA #$00                    ; B1DB
    STA $04                     ; B1DD
    LDA #$04                    ; B1DF
    STA $05                     ; B1E1
    LDA #$14                    ; B1E3
    STA $02                     ; B1E5
    LDA #$03                    ; B1E7
    STA $03                     ; B1E9
    LDA #$0A                    ; B1EB
    STA $06                     ; B1ED
    LDA #$02                    ; B1EF
    STA $07                     ; B1F1
    JSR QueueScreenBlock        ; B1F3
    JSR EndFrame                ; B1F6
    LDA #$00                    ; B1F9
    STA $04                     ; B1FB
    LDA #$04                    ; B1FD
    STA $05                     ; B1FF
    LDA #$14                    ; B201
    STA $02                     ; B203
    LDA #$03                    ; B205
    STA $03                     ; B207
    LDA #$0A                    ; B209
    STA $06                     ; B20B
    LDA #$02                    ; B20D
    STA $07                     ; B20F
    JSR QueueScreenBlock_2      ; B211
    JSR EndFrame                ; B214
    LDA #$40                    ; B217
    STA $04                     ; B219
    LDA #$04                    ; B21B
    STA $05                     ; B21D
    LDA #$54                    ; B21F
    STA $02                     ; B221
    LDA #$03                    ; B223
    STA $03                     ; B225
    LDA #$0A                    ; B227
    STA $06                     ; B229
    LDA #$02                    ; B22B
    STA $07                     ; B22D
    JSR QueueScreenBlock        ; B22F
    LDA #$40                    ; B232
    STA $04                     ; B234
    LDA #$04                    ; B236
    STA $05                     ; B238
    LDA #$54                    ; B23A
    STA $02                     ; B23C
    LDA #$03                    ; B23E
    STA $03                     ; B240
    LDA #$0A                    ; B242
    STA $06                     ; B244
    LDA #$02                    ; B246
    STA $07                     ; B248
    JSR QueueScreenBlock_2      ; B24A
    JSR EndFrame                ; B24D
    JMP B10D_B2CB               ; B250
B10D_B253:
    JSR EndFrame                ; B253
    LDA #$C0                    ; B256
    STA $04                     ; B258
    LDA #$04                    ; B25A
    STA $05                     ; B25C
    LDA #$14                    ; B25E
    STA $02                     ; B260
    LDA #$03                    ; B262
    STA $03                     ; B264
    LDA #$0A                    ; B266
    STA $06                     ; B268
    LDA #$02                    ; B26A
    STA $07                     ; B26C
    JSR QueueScreenBlock        ; B26E
    LDA #$C0                    ; B271
    STA $04                     ; B273
    LDA #$04                    ; B275
    STA $05                     ; B277
    LDA #$14                    ; B279
    STA $02                     ; B27B
    LDA #$03                    ; B27D
    STA $03                     ; B27F
    LDA #$0A                    ; B281
    STA $06                     ; B283
    LDA #$02                    ; B285
    STA $07                     ; B287
    JSR QueueScreenBlock_2      ; B289
    JSR EndFrame                ; B28C
    JSR EndFrame                ; B28F
    LDA #$00                    ; B292
    STA $04                     ; B294
    LDA #$05                    ; B296
    STA $05                     ; B298
    LDA #$54                    ; B29A
    STA $02                     ; B29C
    LDA #$03                    ; B29E
    STA $03                     ; B2A0
    LDA #$0A                    ; B2A2
    STA $06                     ; B2A4
    LDA #$02                    ; B2A6
    STA $07                     ; B2A8
    JSR QueueScreenBlock        ; B2AA
    LDA #$00                    ; B2AD
    STA $04                     ; B2AF
    LDA #$05                    ; B2B1
    STA $05                     ; B2B3
    LDA #$54                    ; B2B5
    STA $02                     ; B2B7
    LDA #$03                    ; B2B9
    STA $03                     ; B2BB
    LDA #$0A                    ; B2BD
    STA $06                     ; B2BF
    LDA #$02                    ; B2C1
    STA $07                     ; B2C3
    JSR QueueScreenBlock_2      ; B2C5
    JSR EndFrame                ; B2C8
B10D_B2CB:
    LDX #$00                    ; B2CB
    LDA #$00                    ; B2CD
    STA $0928                   ; B2CF
PowerMeterLoop:
; per frame: the meter ball $09C4 swings between $3C and $5C ($092A), cue frame $0928 cycles, panel blocks blink by $095E; A strikes: speed $0610 from the meter, a too weak shot is dropped (EvaluateShot), else SetBallVelocities
    JSR JmpClrACTFun            ; B2D2
    LDX $0928                   ; B2D5
    LDA LD028,X                 ; B2D8
    LDX $09C4                   ; B2DB
    LDY #$BF                    ; B2DE
    JSR DrawSpriteAt            ; B2E0
    LDA #$00                    ; B2E3
    STA $06FA                   ; B2E5
    STA $09E5                   ; B2E8
    STA $09E6                   ; B2EB
B10D_B2EE:
    LDX $06FA                   ; B2EE
    LDA $08E0,X                 ; B2F1
    CMP #$70                    ; B2F4
    BCS B10D_B33B               ; B2F6
    LDA $0630,X                 ; B2F8
    STA $06CD                   ; B2FB
    LDA $0650,X                 ; B2FE
    STA $06CF                   ; B301
    LDA LD254,X                 ; B304
    STA $AD                     ; B307
    LDA $0930,X                 ; B309
    CLC                         ; B30C
    ADC $0940,X                 ; B30D
    STA $06B8                   ; B310
    STX $092C                   ; B313
    STX $0951                   ; B316
    CLC                         ; B319
    ROL $092C                   ; B31A
    LDX $092C                   ; B31D
    LDA LD264,X                 ; B320
    STA $04                     ; B323
    LDA LD264+1,X               ; B325
    STA $05                     ; B328
    LDX $0951                   ; B32A
    LDY $06B8                   ; B32D
    LDA ($04),Y                 ; B330
    LDX $06CD                   ; B332
    LDY $06CF                   ; B335
    JSR DrawSpriteAt            ; B338
B10D_B33B:
    INC $06FA                   ; B33B
    LDA $06FA                   ; B33E
    CMP $06A1                   ; B341
    BNE B10D_B2EE               ; B344
    LDA $09E0                   ; B346
    CMP #$01                    ; B349
    BEQ B10D_B361               ; B34B
    LDA #$00                    ; B34D
    STA $AD                     ; B34F
    LDY $0A10                   ; B351
    LDA LD02C,Y                 ; B354
    LDX #$50                    ; B357
    LDY #$DC                    ; B359
    JSR DrawSpriteAt            ; B35B
    JMP B10D_B361               ; B35E
B10D_B361:
    LDA $09E0                   ; B361
    CMP #$01                    ; B364
    BEQ B10D_B399               ; B366
    LDA LD00E                   ; B368
    LDX #$5D                    ; B36B
    LDY #$CC                    ; B36D
    JSR DrawSpriteAt            ; B36F
    LDA LD00E                   ; B372
    LDX #$55                    ; B375
    LDY #$CC                    ; B377
    JSR DrawSpriteAt            ; B379
    LDY $09E9                   ; B37C
    LDA LD00E,Y                 ; B37F
    LDX #$4D                    ; B382
    LDY #$CC                    ; B384
    JSR DrawSpriteAt            ; B386
    LDY $09EA                   ; B389
    LDA LD00E,Y                 ; B38C
    LDX #$45                    ; B38F
    LDY #$CC                    ; B391
    JSR DrawSpriteAt            ; B393
    JMP B10D_B3B3               ; B396
B10D_B399:
    LDY $09E5                   ; B399
    LDA LD00E,Y                 ; B39C
    LDX #$4D                    ; B39F
    LDY #$CC                    ; B3A1
    JSR DrawSpriteAt            ; B3A3
    LDY $09E6                   ; B3A6
    LDA LD00E                   ; B3A9
    LDX #$45                    ; B3AC
    LDY #$CC                    ; B3AE
    JSR DrawSpriteAt            ; B3B0
B10D_B3B3:
    LDY $09C2                   ; B3B3
    LDA LD254,Y                 ; B3B6
    STA $AD                     ; B3B9
    LDA LD018,Y                 ; B3BB
    LDX #$33                    ; B3BE
    LDY #$D4                    ; B3C0
    JSR DrawSpriteAt            ; B3C2
    JSR EndFrame                ; B3C5
    JSR JmpReadPadsTwice        ; B3C8
    LDA PadPressed              ; B3CB
    AND #$80                    ; B3CD
    BNE B10D_B3D4               ; B3CF
    JMP B10D_B45A               ; B3D1
B10D_B3D4:
    JSR EndFrame                ; B3D4
    LDA #$14                    ; B3D7
    STA $04                     ; B3D9
    LDA #$03                    ; B3DB
    STA $05                     ; B3DD
    LDA #$14                    ; B3DF
    STA $02                     ; B3E1
    LDA #$03                    ; B3E3
    STA $03                     ; B3E5
    LDA #$0A                    ; B3E7
    STA $06                     ; B3E9
    LDA #$02                    ; B3EB
    STA $07                     ; B3ED
    JSR QueueScreenBlock        ; B3EF
    LDA #$14                    ; B3F2
    STA $04                     ; B3F4
    LDA #$03                    ; B3F6
    STA $05                     ; B3F8
    LDA #$14                    ; B3FA
    STA $02                     ; B3FC
    LDA #$03                    ; B3FE
    STA $03                     ; B400
    LDA #$0A                    ; B402
    STA $06                     ; B404
    LDA #$02                    ; B406
    STA $07                     ; B408
    JSR QueueScreenBlock_2      ; B40A
    JSR EndFrame                ; B40D
    JSR EndFrame                ; B410
    LDA #$54                    ; B413
    STA $04                     ; B415
    LDA #$03                    ; B417
    STA $05                     ; B419
    LDA #$54                    ; B41B
    STA $02                     ; B41D
    LDA #$03                    ; B41F
    STA $03                     ; B421
    LDA #$0A                    ; B423
    STA $06                     ; B425
    LDA #$02                    ; B427
    STA $07                     ; B429
    JSR QueueScreenBlock        ; B42B
    LDA #$54                    ; B42E
    STA $04                     ; B430
    LDA #$03                    ; B432
    STA $05                     ; B434
    LDA #$54                    ; B436
    STA $02                     ; B438
    LDA #$03                    ; B43A
    STA $03                     ; B43C
    LDA #$0A                    ; B43E
    STA $06                     ; B440
    LDA #$02                    ; B442
    STA $07                     ; B444
    JSR QueueScreenBlock_2      ; B446
    JSR EndFrame                ; B449
    LDA #$00                    ; B44C
    STA $09E4                   ; B44E
    STA $09E5                   ; B451
    STA $09E6                   ; B454
    JMP B10D_B5C8               ; B457
B10D_B45A:
    LDA $09E3                   ; B45A
    CMP #$00                    ; B45D
    BEQ B10D_B464               ; B45F
    JMP B10D_B4F3               ; B461
B10D_B464:
    LDA $095E                   ; B464
    CMP #$05                    ; B467
    BNE B10D_B4AA               ; B469
    JSR EndFrame                ; B46B
    LDA #$4C                    ; B46E
    STA $04                     ; B470
    LDA #$04                    ; B472
    STA $05                     ; B474
    LDA #$5A                    ; B476
    STA $02                     ; B478
    LDA #$03                    ; B47A
    STA $03                     ; B47C
    LDA #$02                    ; B47E
    STA $06                     ; B480
    LDA #$02                    ; B482
    STA $07                     ; B484
    JSR QueueScreenBlock        ; B486
    LDA #$4C                    ; B489
    STA $04                     ; B48B
    LDA #$04                    ; B48D
    STA $05                     ; B48F
    LDA #$5A                    ; B491
    STA $02                     ; B493
    LDA #$03                    ; B495
    STA $03                     ; B497
    LDA #$02                    ; B499
    STA $06                     ; B49B
    LDA #$02                    ; B49D
    STA $07                     ; B49F
    JSR QueueScreenBlock_2      ; B4A1
    JSR EndFrame                ; B4A4
    JMP B10D_B57C               ; B4A7
B10D_B4AA:
    LDA $095E                   ; B4AA
    CMP #$0A                    ; B4AD
    BEQ B10D_B4B4               ; B4AF
    JMP B10D_B57C               ; B4B1
B10D_B4B4:
    JSR EndFrame                ; B4B4
    LDA #$46                    ; B4B7
    STA $04                     ; B4B9
    LDA #$04                    ; B4BB
    STA $05                     ; B4BD
    LDA #$5A                    ; B4BF
    STA $02                     ; B4C1
    LDA #$03                    ; B4C3
    STA $03                     ; B4C5
    LDA #$02                    ; B4C7
    STA $06                     ; B4C9
    LDA #$02                    ; B4CB
    STA $07                     ; B4CD
    JSR QueueScreenBlock        ; B4CF
    LDA #$46                    ; B4D2
    STA $04                     ; B4D4
    LDA #$04                    ; B4D6
    STA $05                     ; B4D8
    LDA #$5A                    ; B4DA
    STA $02                     ; B4DC
    LDA #$03                    ; B4DE
    STA $03                     ; B4E0
    LDA #$02                    ; B4E2
    STA $06                     ; B4E4
    LDA #$02                    ; B4E6
    STA $07                     ; B4E8
    JSR QueueScreenBlock_2      ; B4EA
    JSR EndFrame                ; B4ED
    JMP B10D_B57C               ; B4F0
B10D_B4F3:
    LDA $095E                   ; B4F3
    CMP #$05                    ; B4F6
    BNE B10D_B536               ; B4F8
    JSR EndFrame                ; B4FA
    LDA #$CC                    ; B4FD
    STA $04                     ; B4FF
    LDA #$04                    ; B501
    STA $05                     ; B503
    LDA #$56                    ; B505
    STA $02                     ; B507
    LDA #$03                    ; B509
    STA $03                     ; B50B
    LDA #$04                    ; B50D
    STA $06                     ; B50F
    LDA #$02                    ; B511
    STA $07                     ; B513
    JSR QueueScreenBlock        ; B515
    LDA #$CC                    ; B518
    STA $04                     ; B51A
    LDA #$04                    ; B51C
    STA $05                     ; B51E
    LDA #$56                    ; B520
    STA $02                     ; B522
    LDA #$03                    ; B524
    STA $03                     ; B526
    LDA #$04                    ; B528
    STA $06                     ; B52A
    LDA #$02                    ; B52C
    STA $07                     ; B52E
    JSR QueueScreenBlock_2      ; B530
    JMP B10D_B57C               ; B533
B10D_B536:
    LDA $095E                   ; B536
    CMP #$0A                    ; B539
    BEQ B10D_B540               ; B53B
    JMP B10D_B57C               ; B53D
B10D_B540:
    JSR EndFrame                ; B540
    LDA #$02                    ; B543
    STA $04                     ; B545
    LDA #$05                    ; B547
    STA $05                     ; B549
    LDA #$56                    ; B54B
    STA $02                     ; B54D
    LDA #$03                    ; B54F
    STA $03                     ; B551
    LDA #$04                    ; B553
    STA $06                     ; B555
    LDA #$02                    ; B557
    STA $07                     ; B559
    JSR QueueScreenBlock        ; B55B
    LDA #$02                    ; B55E
    STA $04                     ; B560
    LDA #$05                    ; B562
    STA $05                     ; B564
    LDA #$56                    ; B566
    STA $02                     ; B568
    LDA #$03                    ; B56A
    STA $03                     ; B56C
    LDA #$04                    ; B56E
    STA $06                     ; B570
    LDA #$02                    ; B572
    STA $07                     ; B574
    JSR QueueScreenBlock_2      ; B576
    JMP B10D_B57C               ; B579
B10D_B57C:
    INC $095E                   ; B57C
    LDA $095E                   ; B57F
    CMP #$0B                    ; B582
    BCC B10D_B58B               ; B584
    LDA #$00                    ; B586
    STA $095E                   ; B588
B10D_B58B:
    JSR EndFrame                ; B58B
    INC $0928                   ; B58E
    LDA $0928                   ; B591
    CMP #$04                    ; B594
    BCC B10D_B59D               ; B596
    LDA #$00                    ; B598
    STA $0928                   ; B59A
B10D_B59D:
    LDA $092A                   ; B59D
    CMP #$70                    ; B5A0
    BCS B10D_B5AA               ; B5A2
    INC $09C4                   ; B5A4
    JMP B10D_B5AD               ; B5A7
B10D_B5AA:
    DEC $09C4                   ; B5AA
B10D_B5AD:
    LDA $09C4                   ; B5AD
    CMP #$5C                    ; B5B0
    BCC B10D_B5BC               ; B5B2
    LDA #$FF                    ; B5B4
    STA $092A                   ; B5B6
    JMP B10D_B5C5               ; B5B9
B10D_B5BC:
    CMP #$3C                    ; B5BC
    BCS B10D_B5C5               ; B5BE
    LDA #$00                    ; B5C0
    STA $092A                   ; B5C2
B10D_B5C5:
    JMP PowerMeterLoop          ; B5C5
B10D_B5C8:
    LDA #$00                    ; B5C8
    STA $0A32                   ; B5CA
    STA $0A33                   ; B5CD
    STA $0A35                   ; B5D0
    LDA #$01                    ; B5D3
    STA $09E7                   ; B5D5
    LDA $09C4                   ; B5D8
    STA $06F2                   ; B5DB
B10D_B5DE:
    LDA $06F2                   ; B5DE
    SEC                         ; B5E1
    SBC #$04                    ; B5E2
    STA $06F2                   ; B5E4
    INC $0610                   ; B5E7
    LDA $06F2                   ; B5EA
    CMP #$3C                    ; B5ED
    BCS B10D_B5DE               ; B5EF
    INC $0610                   ; B5F1
    LDA $080A                   ; B5F4
    CMP #$02                    ; B5F7
    BCS B10D_B636               ; B5F9
    LDA $0610                   ; B5FB
    CMP #$03                    ; B5FE
    BCS B10D_B636               ; B600
    LDA #$00                    ; B602
    STA $0928                   ; B604
    STA $092A                   ; B607
    STA $0610                   ; B60A
    STA $080A                   ; B60D
    LDA #$3C                    ; B610
    STA $09C4                   ; B612
    JSR EndFrame                ; B615
    JSR EndFrame                ; B618
    JSR EndFrame                ; B61B
    JSR EndFrame                ; B61E
    JSR EndFrame                ; B621
    JSR EndFrame                ; B624
    JSR EndFrame                ; B627
    JSR EndFrame                ; B62A
    JSR EndFrame                ; B62D
    JSR EndFrame                ; B630
    JMP EvaluateShot            ; B633
B10D_B636:
    LDA #$FF                    ; B636
    STA $0660                   ; B638
    STA $06F2                   ; B63B
    LDA $06A2                   ; B63E
    STA $0600                   ; B641
SetBallVelocities:
; speed $0610 at least 6 (unless $080A >= 2); each ball on the table with $0660,X >= $10 gets X/Y velocity from its direction $0600,X through the tables $E001-$E302; also reached from the fixed bank ($CBC4) after a collision
    LDA $080A                   ; B644
    CMP #$02                    ; B647
    BCS B10D_B657               ; B649
    LDA $0610                   ; B64B
    CMP #$06                    ; B64E
    BCS B10D_B657               ; B650
    LDA #$06                    ; B652
    STA $0610                   ; B654
B10D_B657:
    LDA #$00                    ; B657
    STA $06FC                   ; B659
B10D_B65C:
    LDX $06FC                   ; B65C
    LDA $08E0,X                 ; B65F
    CMP #$70                    ; B662
    BCS B10D_B66D               ; B664
    LDA $0660,X                 ; B666
    CMP #$10                    ; B669
    BCS B10D_B680               ; B66B
B10D_B66D:
    INC $06FC                   ; B66D
    LDA $06FC                   ; B670
    CMP $06A1                   ; B673
    BCC B10D_B65C               ; B676
    LDA #$00                    ; B678
    STA $06FC                   ; B67A
    JMP B10D_B706               ; B67D
B10D_B680:
    LDA $0600,X                 ; B680
    BMI B10D_B6AA               ; B683
    CLC                         ; B685
    ADC $0600,X                 ; B686
    STA $069C                   ; B689
    LDY $069C                   ; B68C
    LDA LE001,Y                 ; B68F
    STA $0820,X                 ; B692
    LDA LE002,Y                 ; B695
    STA $0680,X                 ; B698
    LDA LE201,Y                 ; B69B
    STA $0830,X                 ; B69E
    LDA LE202,Y                 ; B6A1
    STA $0670,X                 ; B6A4
    JMP B10D_B6CC               ; B6A7
B10D_B6AA:
    CLC                         ; B6AA
    ADC $0600,X                 ; B6AB
    STA $069C                   ; B6AE
    LDY $069C                   ; B6B1
    LDA LE101,Y                 ; B6B4
    STA $0820,X                 ; B6B7
    LDA LE102,Y                 ; B6BA
    STA $0680,X                 ; B6BD
    LDA LE301,Y                 ; B6C0
    STA $0830,X                 ; B6C3
    LDA LE302,Y                 ; B6C6
    STA $0670,X                 ; B6C9
B10D_B6CC:
    LDA $0680,X                 ; B6CC
    BPL B10D_B6D9               ; B6CF
    LDA $0820,X                 ; B6D1
    EOR #$FF                    ; B6D4
    STA $0820,X                 ; B6D6
B10D_B6D9:
    LDA $0670,X                 ; B6D9
    BPL B10D_B6E6               ; B6DC
    LDA $0830,X                 ; B6DE
    EOR #$FF                    ; B6E1
    STA $0830,X                 ; B6E3
B10D_B6E6:
    LDA $0820,X                 ; B6E6
    STA EVTConvert,X            ; B6E9
    LDA $0830,X                 ; B6EC
    STA $0960,X                 ; B6EF
    LSR $0820,X                 ; B6F2
    LSR $0830,X                 ; B6F5
    INC $06FC                   ; B6F8
    LDA $06FC                   ; B6FB
    CMP $06A1                   ; B6FE
    BCS B10D_B706               ; B701
    JMP B10D_B65C               ; B703
B10D_B706:
    LDA #$00                    ; B706
    STA $06FC                   ; B708
MoveBallsLoop:
; one movement step for ball $06FC (JMPs back from the per-ball code, $BC64, $BD84): count-down $09F0, speed $0610 against EVTAction, then the position, cushion and pocket tests
    LDX $06FC                   ; B70B
    LDA $08E0,X                 ; B70E
    CMP #$70                    ; B711
    BCC B10D_B718               ; B713
    JMP B10D_B792               ; B715
B10D_B718:
    LDA $09F0,X                 ; B718
    CMP #$00                    ; B71B
    BEQ B10D_B722               ; B71D
    DEC $09F0,X                 ; B71F
B10D_B722:
    LDA EVTAction,X             ; B722
    CMP $0610,X                 ; B725
    BCC B10D_B7A8               ; B728
    INC $06B4                   ; B72A
    LDA $0610,X                 ; B72D
    CMP #$00                    ; B730
    BEQ B10D_B792               ; B732
    INC $08D0,X                 ; B734
    CMP #$04                    ; B737
    BCC B10D_B745               ; B739
    LDA $08D0,X                 ; B73B
    CMP #$17                    ; B73E
    BCC B10D_B792               ; B740
    JMP B10D_B75D               ; B742
B10D_B745:
    CMP #$02                    ; B745
    BCC B10D_B753               ; B747
    LDA $08D0,X                 ; B749
    CMP #$2C                    ; B74C
    BCC B10D_B792               ; B74E
    JMP B10D_B75D               ; B750
B10D_B753:
    LDA $08D0,X                 ; B753
    CMP #$40                    ; B756
    BCC B10D_B792               ; B758
    JMP B10D_B75D               ; B75A
B10D_B75D:
    LDA $0610,X                 ; B75D
    CMP #$02                    ; B760
    BNE B10D_B769               ; B762
    LDA #$84                    ; B764
    STA $09F0,X                 ; B766
B10D_B769:
    LDA $0610,X                 ; B769
    CMP #$02                    ; B76C
    BCS B10D_B78A               ; B76E
    LDA $09F0,X                 ; B770
    BEQ B10D_B78A               ; B773
    LDA $09F0,X                 ; B775
    CMP #$40                    ; B778
    BCS B10D_B78A               ; B77A
    LSR $0830,X                 ; B77C
    LSR $0820,X                 ; B77F
    LDA #$00                    ; B782
    STA $08D0,X                 ; B784
    JMP B10D_B792               ; B787
B10D_B78A:
    LDA #$00                    ; B78A
    STA $08D0,X                 ; B78C
    DEC $0610,X                 ; B78F
B10D_B792:
    INC $06FC                   ; B792
    LDA $06FC                   ; B795
    CMP $06A1                   ; B798
    BCS B10D_B7A0               ; B79B
    JMP MoveBallsLoop           ; B79D
B10D_B7A0:
    LDA #$00                    ; B7A0
    STA $06FC                   ; B7A2
    JMP EndBallMoveStep         ; B7A5
B10D_B7A8:
    LDA $0620,X                 ; B7A8
    STA $06CC                   ; B7AB
    LDA $0640,X                 ; B7AE
    STA $06CE                   ; B7B1
    LDA $0630,X                 ; B7B4
    STA $06CD                   ; B7B7
    LDA $0650,X                 ; B7BA
    STA $06CF                   ; B7BD
    LDA $0830,X                 ; B7C0
    STA $06B2                   ; B7C3
    LDA $0820,X                 ; B7C6
    STA $06B0                   ; B7C9
    LDA $0670,X                 ; B7CC
    BMI B10D_B7E7               ; B7CF
    LDA $06CC                   ; B7D1
    CLC                         ; B7D4
    ADC $06B2                   ; B7D5
    STA $06CC                   ; B7D8
    LDA $06CD                   ; B7DB
    ADC $06B3                   ; B7DE
    STA $06CD                   ; B7E1
    JMP B10D_B7FA               ; B7E4
B10D_B7E7:
    LDA $06CC                   ; B7E7
    SEC                         ; B7EA
    SBC $06B2                   ; B7EB
    STA $06CC                   ; B7EE
    LDA $06CD                   ; B7F1
    SBC $06B3                   ; B7F4
    STA $06CD                   ; B7F7
B10D_B7FA:
    LDA $0680,X                 ; B7FA
    BMI B10D_B815               ; B7FD
    LDA $06CE                   ; B7FF
    CLC                         ; B802
    ADC $06B0                   ; B803
    STA $06CE                   ; B806
    LDA $06CF                   ; B809
    ADC $06B1                   ; B80C
    STA $06CF                   ; B80F
    JMP B10D_B828               ; B812
B10D_B815:
    LDA $06CE                   ; B815
    SEC                         ; B818
    SBC $06B0                   ; B819
    STA $06CE                   ; B81C
    LDA $06CF                   ; B81F
    SBC $06B1                   ; B822
    STA $06CF                   ; B825
B10D_B828:
    LDA $06CC                   ; B828
    STA $0620,X                 ; B82B
    LDA $06CE                   ; B82E
    STA $0640,X                 ; B831
    LDA $06CD                   ; B834
    STA $0630,X                 ; B837
    LDA $06CF                   ; B83A
    STA $0650,X                 ; B83D
    INC EVTAction,X             ; B840
    INC $0910,X                 ; B843
    LDA $0910,X                 ; B846
    CMP #$01                    ; B849
    BEQ B10D_B850               ; B84B
    JMP B10D_B903               ; B84D
B10D_B850:
    LDA $0830,X                 ; B850
    CMP $0820,X                 ; B853
    BCC B10D_B8AC               ; B856
    LDA $0960,X                 ; B858
    STA $0952                   ; B85B
    LDA #$00                    ; B85E
    STA $0953                   ; B860
    LDA EVTParent,X             ; B863
    STA $0956                   ; B866
    LDA EVTSpeed,X              ; B869
    STA $0957                   ; B86C
    LDA $0956                   ; B86F
    CLC                         ; B872
    ADC $0952                   ; B873
    STA $0956                   ; B876
    LDA $0957                   ; B879
    ADC $0953                   ; B87C
    STA $0957                   ; B87F
    LDA $0956                   ; B882
    STA EVTParent,X             ; B885
    LDA $0957                   ; B888
    STA EVTSpeed,X              ; B88B
    LDA EVTSpeed,X              ; B88E
    CMP #$02                    ; B891
    BCC B10D_B900               ; B893
    LDA #$00                    ; B895
    STA EVTSpeed,X              ; B897
    INC $0940,X                 ; B89A
    LDA $0940,X                 ; B89D
    CMP #$08                    ; B8A0
    BCC B10D_B900               ; B8A2
    LDA #$00                    ; B8A4
    STA $0940,X                 ; B8A6
    JMP B10D_B900               ; B8A9
B10D_B8AC:
    LDA EVTConvert,X            ; B8AC
    STA $0954                   ; B8AF
    LDA #$00                    ; B8B2
    STA $0955                   ; B8B4
    LDA EVTAngle,X              ; B8B7
    STA $0958                   ; B8BA
    LDA $09B0,X                 ; B8BD
    STA $0959                   ; B8C0
    LDA $0958                   ; B8C3
    CLC                         ; B8C6
    ADC $0954                   ; B8C7
    STA $0958                   ; B8CA
    LDA $0959                   ; B8CD
    ADC $0955                   ; B8D0
    STA $0959                   ; B8D3
    LDA $0958                   ; B8D6
    STA EVTAngle,X              ; B8D9
    LDA $0959                   ; B8DC
    STA $09B0,X                 ; B8DF
    LDA $09B0,X                 ; B8E2
    CMP #$02                    ; B8E5
    BCC B10D_B900               ; B8E7
    LDA #$00                    ; B8E9
    STA $09B0,X                 ; B8EB
    INC $0940,X                 ; B8EE
    LDA $0940,X                 ; B8F1
    CMP #$08                    ; B8F4
    BCC B10D_B900               ; B8F6
    LDA #$00                    ; B8F8
    STA $0940,X                 ; B8FA
    JMP B10D_B900               ; B8FD
B10D_B900:
    JMP MoveBallsNextBall       ; B900
B10D_B903:
    CMP #$02                    ; B903
    BNE B10D_B90C               ; B905
    LDA #$00                    ; B907
    STA $0910,X                 ; B909
B10D_B90C:
    STX $069F                   ; B90C
    LDA #$00                    ; B90F
    STA $06A0                   ; B911
B10D_B914:
    LDA $069F                   ; B914
    CMP $06A0                   ; B917
    BNE B10D_B91F               ; B91A
    JMP B10D_BA3B               ; B91C
B10D_B91F:
    LDX $069F                   ; B91F
    LDY $06A0                   ; B922
    LDA $08E0,Y                 ; B925
    CMP #$70                    ; B928
    BCC B10D_B92F               ; B92A
    JMP B10D_BA3B               ; B92C
B10D_B92F:
    LDA $08B0,X                 ; B92F
    CMP #$00                    ; B932
    BEQ B10D_B958               ; B934
    LDA $08B0,Y                 ; B936
    CMP #$00                    ; B939
    BEQ B10D_B952               ; B93B
    LDA $08B0,X                 ; B93D
    SEC                         ; B940
    SBC #$01                    ; B941
    STA $08B0,X                 ; B943
    LDA $08B0,Y                 ; B946
    SEC                         ; B949
    SBC #$01                    ; B94A
    STA $08B0,Y                 ; B94C
    JMP B10D_BA3B               ; B94F
B10D_B952:
    DEC $08B0,X                 ; B952
    JMP B10D_B968               ; B955
B10D_B958:
    LDA $08B0,Y                 ; B958
    STA $06F2                   ; B95B
    CMP #$00                    ; B95E
    BEQ B10D_B968               ; B960
    DEC $06F2                   ; B962
    STA $08B0,Y                 ; B965
B10D_B968:
    LDA $0630,X                 ; B968
    CMP $0630,Y                 ; B96B
    BCS B10D_B97D               ; B96E
    LDA $0630,Y                 ; B970
    SEC                         ; B973
    SBC $0630,X                 ; B974
    STA $06B8                   ; B977
    JMP B10D_B984               ; B97A
B10D_B97D:
    SEC                         ; B97D
    SBC $0630,Y                 ; B97E
    STA $06B8                   ; B981
B10D_B984:
    LDA $0650,X                 ; B984
    CMP $0650,Y                 ; B987
    BCS B10D_B999               ; B98A
    LDA $0650,Y                 ; B98C
    SEC                         ; B98F
    SBC $0650,X                 ; B990
    STA $06BA                   ; B993
    JMP B10D_B9A0               ; B996
B10D_B999:
    SEC                         ; B999
    SBC $0650,Y                 ; B99A
    STA $06BA                   ; B99D
B10D_B9A0:
    LDA $06B8                   ; B9A0
    CMP $0690                   ; B9A3
    BCS B10D_B9B3               ; B9A6
    LDA $06BA                   ; B9A8
    CMP $0690                   ; B9AB
    BCS B10D_B9B3               ; B9AE
    JMP B10D_B9B6               ; B9B0
B10D_B9B3:
    JMP B10D_BA3B               ; B9B3
B10D_B9B6:
    STY $06F2                   ; B9B6
    LDY $06B8                   ; B9B9
    LDA LD215,Y                 ; B9BC
    STA $06BC                   ; B9BF
    LDY $06BA                   ; B9C2
    LDA LD215,Y                 ; B9C5
    STA $06BE                   ; B9C8
    LDY $06F2                   ; B9CB
    LDA $06BC                   ; B9CE
    CLC                         ; B9D1
    ADC $06BE                   ; B9D2
    STA $06BC                   ; B9D5
    LDA $06BC                   ; B9D8
    CMP #$42                    ; B9DB
    BCS B10D_BA3B               ; B9DD
    LDA $09E0                   ; B9DF
    CMP #$01                    ; B9E2
    BNE B10D_BA05               ; B9E4
    LDA $09EC                   ; B9E6
    CMP #$FF                    ; B9E9
    BNE B10D_BA05               ; B9EB
    STY $09EF                   ; B9ED
    LDA $09EF                   ; B9F0
    CMP $09C2                   ; B9F3
    BNE B10D_BA00               ; B9F6
    LDA #$00                    ; B9F8
    STA $09EC                   ; B9FA
    JMP B10D_BA05               ; B9FD
B10D_BA00:
    LDA #$FF                    ; BA00
    STA $09ED                   ; BA02
B10D_BA05:
    INC $06B5                   ; BA05
    LDX $06B5                   ; BA08
    LDA $069F                   ; BA0B
    CMP #$00                    ; BA0E
    BNE B10D_BA15               ; BA10
    INC $0807                   ; BA12
B10D_BA15:
    STA $0850,X                 ; BA15
    INC $06B5                   ; BA18
    LDX $06B5                   ; BA1B
    LDA $06A0                   ; BA1E
    STA $0850,X                 ; BA21
    LDX $069F                   ; BA24
    LDY $06A0                   ; BA27
    LDA $09C1                   ; BA2A
    STA $08B0,X                 ; BA2D
    STA $08B0,Y                 ; BA30
    LDA #$FF                    ; BA33
    STA $0660,X                 ; BA35
    STA $0660,Y                 ; BA38
B10D_BA3B:
    INC $06A0                   ; BA3B
    LDA $06A0                   ; BA3E
    CMP $06A1                   ; BA41
    BCS B10D_BA49               ; BA44
    JMP B10D_B914               ; BA46
B10D_BA49:
    LDX #$00                    ; BA49
B10D_BA4B:
    LDY #$00                    ; BA4B
    LDA $08E0,X                 ; BA4D
    CMP #$70                    ; BA50
    BCC B10D_BA57               ; BA52
    JMP B10D_BC06               ; BA54
B10D_BA57:
    LDA LD051,Y                 ; BA57
    STA $06B8                   ; BA5A
    LDA LD05D,Y                 ; BA5D
    STA $06BC                   ; BA60
    INY                         ; BA63
    LDA LD051,Y                 ; BA64
    STA $06BA                   ; BA67
    LDA LD05D,Y                 ; BA6A
    STA $06BE                   ; BA6D
    LDA $0630,X                 ; BA70
    CMP $06B8                   ; BA73
    BCC B10D_BA7B               ; BA76
    JMP B10D_BB00               ; BA78
B10D_BA7B:
    CMP $06BA                   ; BA7B
    BCS B10D_BA83               ; BA7E
    JMP B10D_BB00               ; BA80
B10D_BA83:
    LDA $0650,X                 ; BA83
    CMP $06BC                   ; BA86
    BCC B10D_BA90               ; BA89
    BEQ B10D_BA90               ; BA8B
    JMP B10D_BB00               ; BA8D
B10D_BA90:
    CMP $06BE                   ; BA90
    BCS B10D_BA9A               ; BA93
    BEQ B10D_BA9A               ; BA95
    JMP B10D_BB00               ; BA97
B10D_BA9A:
    DEC $06DF                   ; BA9A
    LDA #$12                    ; BA9D
    STA $05CD                   ; BA9F
    LDA #$FF                    ; BAA2
    STA $08E0,X                 ; BAA4
    LDA #$00                    ; BAA7
    STA $0610,X                 ; BAA9
    STX $06F2                   ; BAAC
    LDA $06F2                   ; BAAF
    BNE B10D_BABC               ; BAB2
    LDA #$FF                    ; BAB4
    STA $080F                   ; BAB6
    JMP B10D_BC06               ; BAB9
B10D_BABC:
    LDA $0A32                   ; BABC
    CMP #$00                    ; BABF
    BNE B10D_BACC               ; BAC1
    LDA $06F2                   ; BAC3
    STA $0A32                   ; BAC6
    JMP B10D_BAE2               ; BAC9
B10D_BACC:
    LDA $0A33                   ; BACC
    CMP #$00                    ; BACF
    BNE B10D_BADC               ; BAD1
    LDA $06F2                   ; BAD3
    STA $0A33                   ; BAD6
    JMP B10D_BAE2               ; BAD9
B10D_BADC:
    LDA $06F2                   ; BADC
    STA $0A35                   ; BADF
B10D_BAE2:
    LDY $06C5                   ; BAE2
    STX $06F2                   ; BAE5
    LDA $06F2                   ; BAE8
    STA $08F0,Y                 ; BAEB
    INC $06C5                   ; BAEE
    INC $0A30                   ; BAF1
    LDY $0A31                   ; BAF4
    LDA $0A30                   ; BAF7
    STA $0A20,Y                 ; BAFA
    JMP B10D_BC06               ; BAFD
B10D_BB00:
    INY                         ; BB00
    STY $069C                   ; BB01
    LDA $069C                   ; BB04
    CMP #$0C                    ; BB07
    BCS B10D_BB0E               ; BB09
    JMP B10D_BA57               ; BB0B
B10D_BB0E:
    LDA $0630,X                 ; BB0E
    CMP #$29                    ; BB11
    BCS B10D_BB34               ; BB13
    LDA #$2A                    ; BB15
    STA $0630,X                 ; BB17
    LDA $0600,X                 ; BB1A
    SEC                         ; BB1D
    SBC #$80                    ; BB1E
    STA $0600,X                 ; BB20
    LDA #$00                    ; BB23
    SEC                         ; BB25
    SBC $0600,X                 ; BB26
    STA $0600,X                 ; BB29
    LDA #$00                    ; BB2C
    STA $0670,X                 ; BB2E
    JMP B10D_BB94               ; BB31
B10D_BB34:
    LDA $0630,X                 ; BB34
    CMP #$D7                    ; BB37
    BCC B10D_BB5A               ; BB39
    LDA #$D6                    ; BB3B
    STA $0630,X                 ; BB3D
    LDA $0600,X                 ; BB40
    SEC                         ; BB43
    SBC #$80                    ; BB44
    STA $0600,X                 ; BB46
    LDA #$00                    ; BB49
    SEC                         ; BB4B
    SBC $0600,X                 ; BB4C
    STA $0600,X                 ; BB4F
    LDA #$FF                    ; BB52
    STA $0670,X                 ; BB54
    JMP B10D_BB94               ; BB57
B10D_BB5A:
    LDA $0650,X                 ; BB5A
    CMP #$2A                    ; BB5D
    BCS B10D_BB77               ; BB5F
    LDA #$2B                    ; BB61
    STA $0650,X                 ; BB63
    LDA #$00                    ; BB66
    SEC                         ; BB68
    SBC $0600,X                 ; BB69
    STA $0600,X                 ; BB6C
    LDA #$00                    ; BB6F
    STA $0680,X                 ; BB71
    JMP B10D_BB94               ; BB74
B10D_BB77:
    LDA $0650,X                 ; BB77
    CMP #$96                    ; BB7A
    BCS B10D_BB81               ; BB7C
    JMP B10D_BC06               ; BB7E
B10D_BB81:
    LDA #$95                    ; BB81
    STA $0650,X                 ; BB83
    LDA #$00                    ; BB86
    SEC                         ; BB88
    SBC $0600,X                 ; BB89
    STA $0600,X                 ; BB8C
    LDA #$FF                    ; BB8F
    STA $0680,X                 ; BB91
B10D_BB94:
    LDA #$00                    ; BB94
    STA $08B0,X                 ; BB96
    LDA $0600,X                 ; BB99
    CMP #$F0                    ; BB9C
    BCC B10D_BBA3               ; BB9E
    JMP B10D_BBA7               ; BBA0
B10D_BBA3:
    CMP #$10                    ; BBA3
    BCS B10D_BBAF               ; BBA5
B10D_BBA7:
    LDA #$00                    ; BBA7
    STA $0930,X                 ; BBA9
    JMP B10D_BBFC               ; BBAC
B10D_BBAF:
    CMP #$30                    ; BBAF
    BCS B10D_BBBB               ; BBB1
    LDA #$08                    ; BBB3
    STA $0930,X                 ; BBB5
    JMP B10D_BBFC               ; BBB8
B10D_BBBB:
    CMP #$50                    ; BBBB
    BCS B10D_BBC7               ; BBBD
    LDA #$10                    ; BBBF
    STA $0930,X                 ; BBC1
    JMP B10D_BBFC               ; BBC4
B10D_BBC7:
    CMP #$70                    ; BBC7
    BCS B10D_BBD3               ; BBC9
    LDA #$18                    ; BBCB
    STA $0930,X                 ; BBCD
    JMP B10D_BBFC               ; BBD0
B10D_BBD3:
    CMP #$90                    ; BBD3
    BCS B10D_BBDF               ; BBD5
    LDA #$20                    ; BBD7
    STA $0930,X                 ; BBD9
    JMP B10D_BBFC               ; BBDC
B10D_BBDF:
    CMP #$B0                    ; BBDF
    BCS B10D_BBEB               ; BBE1
    LDA #$28                    ; BBE3
    STA $0930,X                 ; BBE5
    JMP B10D_BBFC               ; BBE8
B10D_BBEB:
    CMP #$D0                    ; BBEB
    BCS B10D_BBF7               ; BBED
    LDA #$30                    ; BBEF
    STA $0930,X                 ; BBF1
    JMP B10D_BBFC               ; BBF4
B10D_BBF7:
    LDA #$38                    ; BBF7
    STA $0930,X                 ; BBF9
B10D_BBFC:
    LDA $080A                   ; BBFC
    BEQ B10D_BC06               ; BBFF
    LDA #$FF                    ; BC01
    STA $080A                   ; BC03
B10D_BC06:
    INX                         ; BC06
    STX $06F2                   ; BC07
    LDA $06F2                   ; BC0A
    CMP $06A1                   ; BC0D
    BCS MoveBallsNextBall       ; BC10
    JMP B10D_BA4B               ; BC12
MoveBallsNextBall:
; ball $06FC + 1, back to MoveBallsLoop until $06A1 balls are done
    INC $06FC                   ; BC15
    LDA $06FC                   ; BC18
    CMP $06A1                   ; BC1B
    BCS EndBallMoveStep         ; BC1E
    JMP MoveBallsLoop           ; BC20
EndBallMoveStep:
; all balls stepped: with collisions listed ($06B5) keeps the positions and goes to ResolveBallCollision; else repeats the step $06DF times, then draws everything and, when every ball has stopped, clears the speeds and goes to EvaluateShot
    LDA $06B5                   ; BC23
    CMP #$01                    ; BC26
    BCC B10D_BC52               ; BC28
    LDX $06B6                   ; BC2A
B10D_BC2D:
    LDA $08E0,X                 ; BC2D
    CMP #$70                    ; BC30
    BCS B10D_BC40               ; BC32
    LDA $0610,X                 ; BC34
    STA EVTDispY,X              ; BC37
    LDA $0600,X                 ; BC3A
    STA EVTDispX,X              ; BC3D
B10D_BC40:
    DEX                         ; BC40
    BNE B10D_BC2D               ; BC41
    LDA $0610                   ; BC43
    STA EVTDispY                ; BC46
    LDA $0600                   ; BC49
    STA EVTDispX                ; BC4C
    JMP ResolveBallCollision    ; BC4F
B10D_BC52:
    LDA #$00                    ; BC52
    STA $06FC                   ; BC54
    LDA $06B4                   ; BC57
    CMP $06DF                   ; BC5A
    BCS B10D_BC67               ; BC5D
    LDA #$00                    ; BC5F
    STA $06B4                   ; BC61
    JMP MoveBallsLoop           ; BC64
B10D_BC67:
    JSR JmpClrACTFun            ; BC67
    LDA #$00                    ; BC6A
    STA $06FA                   ; BC6C
    STA $06B4                   ; BC6F
B10D_BC72:
    LDX $06FA                   ; BC72
    LDA $08E0,X                 ; BC75
    CMP #$70                    ; BC78
    BCS B10D_BCC9               ; BC7A
    LDA $0630,X                 ; BC7C
    STA $06CD                   ; BC7F
    LDA $0650,X                 ; BC82
    STA $06CF                   ; BC85
    LDA $0610,X                 ; BC88
    CMP #$00                    ; BC8B
    BNE B10D_BC92               ; BC8D
    INC $0809                   ; BC8F
B10D_BC92:
    LDA LD254,X                 ; BC92
    STA $AD                     ; BC95
    LDA $0930,X                 ; BC97
    CLC                         ; BC9A
    ADC $0940,X                 ; BC9B
    STA $06F2                   ; BC9E
    STX $092C                   ; BCA1
    STX $0951                   ; BCA4
    CLC                         ; BCA7
    ROL $092C                   ; BCA8
    LDX $092C                   ; BCAB
    LDA LD264,X                 ; BCAE
    STA $04                     ; BCB1
    LDA LD264+1,X               ; BCB3
    STA $05                     ; BCB6
    LDX $0951                   ; BCB8
    LDY $06F2                   ; BCBB
    LDA ($04),Y                 ; BCBE
    LDX $06CD                   ; BCC0
    LDY $06CF                   ; BCC3
    JSR DrawSpriteAt            ; BCC6
B10D_BCC9:
    INC $06FA                   ; BCC9
    LDA $06FA                   ; BCCC
    CMP $06A1                   ; BCCF
    BNE B10D_BC72               ; BCD2
    LDA $09E0                   ; BCD4
    CMP #$01                    ; BCD7
    BEQ B10D_BCEF               ; BCD9
    LDA #$00                    ; BCDB
    STA $AD                     ; BCDD
    LDY $0A10                   ; BCDF
    LDA LD02C,Y                 ; BCE2
    LDX #$50                    ; BCE5
    LDY #$DC                    ; BCE7
    JSR DrawSpriteAt            ; BCE9
    JMP B10D_BCEF               ; BCEC
B10D_BCEF:
    LDX $0928                   ; BCEF
    LDA LD028,X                 ; BCF2
    LDX $09C4                   ; BCF5
    LDY #$BF                    ; BCF8
    JSR DrawSpriteAt            ; BCFA
    LDA $09E0                   ; BCFD
    CMP #$01                    ; BD00
    BEQ B10D_BD35               ; BD02
    LDA LD00E                   ; BD04
    LDX #$5D                    ; BD07
    LDY #$CC                    ; BD09
    JSR DrawSpriteAt            ; BD0B
    LDA LD00E                   ; BD0E
    LDX #$55                    ; BD11
    LDY #$CC                    ; BD13
    JSR DrawSpriteAt            ; BD15
    LDY $09E9                   ; BD18
    LDA LD00E,Y                 ; BD1B
    LDX #$4D                    ; BD1E
    LDY #$CC                    ; BD20
    JSR DrawSpriteAt            ; BD22
    LDY $09EA                   ; BD25
    LDA LD00E,Y                 ; BD28
    LDX #$45                    ; BD2B
    LDY #$CC                    ; BD2D
    JSR DrawSpriteAt            ; BD2F
    JMP B10D_BD4F               ; BD32
B10D_BD35:
    LDY $09E5                   ; BD35
    LDA LD00E,Y                 ; BD38
    LDX #$4D                    ; BD3B
    LDY #$CC                    ; BD3D
    JSR DrawSpriteAt            ; BD3F
    LDY $09E6                   ; BD42
    LDA LD00E                   ; BD45
    LDX #$45                    ; BD48
    LDY #$CC                    ; BD4A
    JSR DrawSpriteAt            ; BD4C
B10D_BD4F:
    LDY $09C2                   ; BD4F
    LDA LD254,Y                 ; BD52
    STA $AD                     ; BD55
    LDA LD018,Y                 ; BD57
    LDX #$33                    ; BD5A
    LDY #$D4                    ; BD5C
    JSR DrawSpriteAt            ; BD5E
    JSR EndFrame                ; BD61
    LDA $0809                   ; BD64
    CMP $06DF                   ; BD67
    BCS B10D_BD87               ; BD6A
    LDA #$00                    ; BD6C
    STA $0809                   ; BD6E
    LDX #$00                    ; BD71
B10D_BD73:
    LDA #$00                    ; BD73
    STA EVTAction,X             ; BD75
    INX                         ; BD78
    STX $06F2                   ; BD79
    LDA $06F2                   ; BD7C
    CMP $06A1                   ; BD7F
    BCC B10D_BD73               ; BD82
    JMP MoveBallsLoop           ; BD84
B10D_BD87:
    LDY #$00                    ; BD87
    LDA #$00                    ; BD89
    STA $0809                   ; BD8B
B10D_BD8E:
    LDA #$00                    ; BD8E
    STA $0660,Y                 ; BD90
    STA EVTAction,Y             ; BD93
    STA $0610,Y                 ; BD96
    INY                         ; BD99
    STY $06F2                   ; BD9A
    LDA $06F2                   ; BD9D
    CMP #$0F                    ; BDA0
    BCC B10D_BD8E               ; BDA2
    LDA $0630                   ; BDA4
    STA $06A4                   ; BDA7
    STA $06AB                   ; BDAA
    LDA $0650                   ; BDAD
    STA $06A6                   ; BDB0
    STA $06AD                   ; BDB3
    JMP EvaluateShot            ; BDB6
ResolveBallCollision:
; sound $11; takes the last two balls of the list $0850 ($06B5 - 2), their positions and directions to $06E0-$06EE, |dx| and |dy|; |dy| >= |dx| goes to SelectCollisionAngleSteep, else angle $0692 from the tables $D21E-$D24B and TurnCollidingBalls
    LDA #$00                    ; BDB9
    STA $09E7                   ; BDBB
    LDA #$11                    ; BDBE
    STA $05CD                   ; BDC0
    LDY $06B5                   ; BDC3
    LDX $0850,Y                 ; BDC6
    STX $06F2                   ; BDC9
    STX $0804                   ; BDCC
    LDA $0630,X                 ; BDCF
    STA $06EA                   ; BDD2
    LDA $0650,X                 ; BDD5
    STA $06EC                   ; BDD8
    LDA EVTDispX,X              ; BDDB
    STA $06E8                   ; BDDE
    LDA EVTDispY,X              ; BDE1
    STA $06EE                   ; BDE4
    STA $0806                   ; BDE7
    DEC $06B5                   ; BDEA
    LDY $06B5                   ; BDED
    LDX $0850,Y                 ; BDF0
    STX $06B7                   ; BDF3
    STX $0803                   ; BDF6
    LDA $0630,X                 ; BDF9
    STA $06E2                   ; BDFC
    LDA $0650,X                 ; BDFF
    STA $06E4                   ; BE02
    LDA EVTDispX,X              ; BE05
    STA $06E0                   ; BE08
    LDA EVTDispY,X              ; BE0B
    STA $06E6                   ; BE0E
    STA $0805                   ; BE11
    DEC $06B5                   ; BE14
    LDA $06E2                   ; BE17
    CMP $06EA                   ; BE1A
    BCS B10D_BE2C               ; BE1D
    LDA $06EA                   ; BE1F
    SEC                         ; BE22
    SBC $06E2                   ; BE23
    STA $06B8                   ; BE26
    JMP B10D_BE33               ; BE29
B10D_BE2C:
    SEC                         ; BE2C
    SBC $06EA                   ; BE2D
    STA $06B8                   ; BE30
B10D_BE33:
    LDA $06E4                   ; BE33
    CMP $06EC                   ; BE36
    BCS B10D_BE48               ; BE39
    LDA $06EC                   ; BE3B
    SEC                         ; BE3E
    SBC $06E4                   ; BE3F
    STA $06BA                   ; BE42
    JMP B10D_BE4F               ; BE45
B10D_BE48:
    SEC                         ; BE48
    SBC $06EC                   ; BE49
    STA $06BA                   ; BE4C
B10D_BE4F:
    LDA $06BA                   ; BE4F
    CMP $06B8                   ; BE52
    BCC B10D_BE5A               ; BE55
    JMP SelectCollisionAngleSteep; BE57
B10D_BE5A:
    LDA $06BA                   ; BE5A
    CMP #$00                    ; BE5D
    BNE B10D_BE6D               ; BE5F
    LDY $06B8                   ; BE61
    LDA LD21E,Y                 ; BE64
    STA $0692                   ; BE67
    JMP TurnCollidingBalls      ; BE6A
B10D_BE6D:
    CMP #$01                    ; BE6D
    BNE B10D_BE7D               ; BE6F
    LDY $06B8                   ; BE71
    LDA LD227,Y                 ; BE74
    STA $0692                   ; BE77
    JMP TurnCollidingBalls      ; BE7A
B10D_BE7D:
    CMP #$02                    ; BE7D
    BNE B10D_BE8D               ; BE7F
    LDY $06B8                   ; BE81
    LDA LD230,Y                 ; BE84
    STA $0692                   ; BE87
    JMP TurnCollidingBalls      ; BE8A
B10D_BE8D:
    CMP #$03                    ; BE8D
    BNE B10D_BE9D               ; BE8F
    LDY $06B8                   ; BE91
    LDA LD239,Y                 ; BE94
    STA $0692                   ; BE97
    JMP TurnCollidingBalls      ; BE9A
B10D_BE9D:
    CMP #$04                    ; BE9D
    BNE B10D_BEAD               ; BE9F
    LDY $06B8                   ; BEA1
    LDA LD242,Y                 ; BEA4
    STA $0692                   ; BEA7
    JMP TurnCollidingBalls      ; BEAA
B10D_BEAD:
    LDY $06B8                   ; BEAD
    LDA LD24B,Y                 ; BEB0
    STA $0692                   ; BEB3
    JMP TurnCollidingBalls      ; BEB6
    .byte $60,$60,$A9,$00,$85,$7E,$A9,$00,$85,$7F,$A9,$80,$85,$87,$A5,$36
    .byte $29,$01,$F0,$04,$A9,$02,$85,$7F,$A5,$36,$29,$02,$F0,$04,$A9,$FE
    .byte $85,$7F,$A5,$36,$29,$04,$F0,$04,$A9,$02,$85,$7E,$A5,$36,$29,$08
    .byte $F0,$04,$A9,$FE,$85,$7E,$60,$A5,$40,$29,$03,$20,$4A,$E6,$FF,$BE
    .byte $00,$BF,$01,$BF,$02,$BF,$60,$60,$60,$60,$00,$00,$00,$00,$00,$00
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
    .byte $00,$00,$00,$00,$00,$00,$00
