; Boot menu -- bank $03E, file $07C000-$07DFFF, CPU $C000-$DFFF
; code 3270 bytes, CPU data 1875, graphics 0, untouched 3979
.segment "BANK_03E"

    .byte $0E
LC001:
    .addr LC009                 ; C001
    .addr LC095                 ; C003
    .addr LC121                 ; C005
    .addr LC1AD                 ; C007
LC009:
    .byte $00,$12,$10,$0F,$00,$FF,$00,$00,$00,$00
    .addr LC015                 ; C013
LC015:
    .byte $0E,$00,$20,$00,$17,$00,$00,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $08,$00,$27,$00,$3D,$00,$32,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $19,$00,$01,$00,$12,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $1A,$00,$04,$00,$14,$00,$2B,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC095:
    .byte $00,$02,$10,$0F,$04,$06,$00,$00,$01,$00
    .addr LC0A1                 ; C09F
LC0A1:
    .byte $0E,$00,$20,$00,$20,$00,$10,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $01,$00,$12,$00,$16,$00,$00,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC101:
    .byte $0E
LC102:
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC121:
    .byte $00,$02,$10,$0F,$0C,$0E,$00,$00,$02,$00
    .addr LC12D                 ; C12B
LC12D:
    .byte $19,$00,$29,$00,$0B,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $10,$00,$3D,$00,$39,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0C,$00,$17,$00,$08,$00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $20,$00,$21,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC1AD:
    .byte $01,$02,$20,$0F,$10,$12,$00,$00,$03,$00
    .addr LC1B9                 ; C1B7
LC1B9:
    .byte $0E,$00,$1D,$00,$2D,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $23,$00,$13,$00,$09,$00,$29,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$20,$00,$0E,$00,$06,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20,$00,$20,$00
; data region $07C239-$07C242 (unused): map table in LoadMap's format: one pointer ($C23B) and the map record it points at (map bank 1, graphics bits $12, header pointer $8001, then $9000 and $9001), the same bytes as Rainbows' and Bird Craze's map record at $C091; read only by LDA $C239,Y / $C23A,Y at $E7ED/$E7F2 in the map loader at $E7C3, whose only caller is the JSR at $D3F2 in the routine at $D3D5, which nothing calls
    .byte $3B,$C2,$01,$12,$01,$80,$00,$90,$01,$90
MenuMain:
    LDA #$01                    ; C243
    STA VT_412C                 ; C245
    LDA #$06                    ; C248
    STA $4118                   ; C24A
    LDA #$13                    ; C24D
    STA $4121                   ; C24F
    LDA #$8D                    ; C252
    STA $4123                   ; C254
    LDA #$13                    ; C257
    STA $412A                   ; C259
    LDA #$A3                    ; C25C
    STA $4120                   ; C25E
    LDA #$01                    ; C261
    STA $412B                   ; C263
    LDA #$00                    ; C266
    STA $4116                   ; C268
    JSR LcdInit                 ; C26B
    LDA #$48                    ; C26E
    STA Reg2010_Shadow          ; C270
    LDA #$00                    ; C272
    STA Reg4106_Shadow          ; C274
    JSR SetSprites8x8           ; C276
    LDA #$3D                    ; C279
    STA AddrA000Bank            ; C27B
    JSR MapRomA000              ; C27D
    JSR CheckWarmBootSignature  ; C280
    BEQ LC2AB                   ; C283
    JSR JmpBiosKeyFun           ; C285
    LDA PadHeld                 ; C288
    ORA PadHeld2                ; C28A
    AND #$C0                    ; C28C
    CMP #$C0                    ; C28E
    BNE LC295                   ; C290
    JSR HardwareTest            ; C292
LC295:
    LDA #$00                    ; C295
    STA ScreenStep              ; C297
    JSR RunTitleScreen          ; C299
    LDA #$00                    ; C29C
    STA ReturnToList            ; C29E
    LDA #$00                    ; C2A1
    STA SavedCategory           ; C2A3
    LDA #$00                    ; C2A6
    STA SavedListCursor         ; C2A8
LC2AB:
    LDA SavedCategory           ; C2AB
    STA CategoryIndex           ; C2AE
    LDA ReturnToList            ; C2B0
    BNE LC2BD                   ; C2B3
    JSR RunCategoryScreen       ; C2B5
    LDA #$00                    ; C2B8
    STA SavedListCursor         ; C2BA
LC2BD:
    LDA SavedListCursor         ; C2BD
    STA ListCursor              ; C2C0
    JSR RunGameList             ; C2C2
    JMP MenuMain                ; C2C5
; data region $07C2C8-$07C2C8 (unused): code: a lone RTS after JMP MenuMain at $C2C5; no branch, jump or pointer reaches it
    .byte $60
HardwareTest:
    LDA #$00                    ; C2C9
    STA StageStartScrollY       ; C2CB
    LDA #$00                    ; C2CD
    STA StageStartScrollX       ; C2CF
    LDA #$01                    ; C2D1
    JSR LoadStageNumber         ; C2D3
    LDA #$20                    ; C2D6
    STA $04                     ; C2D8
    LDA #$00                    ; C2DA
    STA $05                     ; C2DC
    LDA #$00                    ; C2DE
    STA $02                     ; C2E0
    LDA #$00                    ; C2E2
    STA $03                     ; C2E4
    LDA #$20                    ; C2E6
    STA $06                     ; C2E8
    LDA #$01                    ; C2EA
    STA $07                     ; C2EC
    JSR QueueScreenBlock        ; C2EE
    JSR EndFrameWithPalette     ; C2F1
    JSR DrawVersionDigits       ; C2F4
    JSR DrawRamTestResult       ; C2F7
LC2FA:
    JSR JmpClrACTFun            ; C2FA
    JSR JmpBiosKeyFun           ; C2FD
    JSR DrawPadButtons          ; C300
    LDA PadHeld                 ; C303
    AND #$84                    ; C305
    CMP #$84                    ; C307
    BEQ LC311                   ; C309
    JSR EndFrame                ; C30B
    JMP LC2FA                   ; C30E
LC311:
    LDA #$00                    ; C311
    STA ScreenStep              ; C313
LC315:
    JSR JmpClrACTFun            ; C315
    JSR JmpBiosKeyFun           ; C318
    LDY ScreenStep              ; C31B
    LDA LC351,Y                 ; C31D
    STA $00                     ; C320
    LDA #$00                    ; C322
    STA $02                     ; C324
    LDA #$04                    ; C326
    STA $03                     ; C328
    LDA #$40                    ; C32A
    STA $06                     ; C32C
    LDA #$00                    ; C32E
    STA $07                     ; C330
    JSR FillMemory              ; C332
    LDA PadPressed              ; C335
    AND #$80                    ; C337
    BEQ LC347                   ; C339
    INC ScreenStep              ; C33B
    LDA ScreenStep              ; C33D
    CMP #$05                    ; C33F
    BCC LC347                   ; C341
    LDA #$00                    ; C343
    STA ScreenStep              ; C345
LC347:
    JSR EndFrame                ; C347
    JMP LC315                   ; C34A
; data region $07C34D-$07C350 (unused): code: JSR $D413 / RTS after JMP $C315 at $C34A; no branch, jump or pointer reaches it
    .byte $20,$13,$D4,$60
LC351:
    .byte $30,$06,$2A,$02,$0D
RunTitleScreen:
    LDA #$00                    ; C356
    STA StageStartScrollY       ; C358
    LDA #$00                    ; C35A
    STA StageStartScrollX       ; C35C
    LDA #$00                    ; C35E
    JSR LoadStageNumber         ; C360
    JSR EndFrameWithPalette     ; C363
    LDA #$00                    ; C366
    STA SndRequest              ; C368
LC36B:
    JSR JmpClrACTFun            ; C36B
    JSR JmpBiosKeyFun           ; C36E
    LDA ScreenStep              ; C371
    CMP #$C0                    ; C373
    BCS LC379                   ; C375
    INC ScreenStep              ; C377
LC379:
    LDA ScreenStep              ; C379
    CMP #$C0                    ; C37B
    BNE LC3E2                   ; C37D
    LDA #$00                    ; C37F
    STA $04                     ; C381
    LDA #$04                    ; C383
    STA $05                     ; C385
    LDA #$40                    ; C387
    STA $02                     ; C389
    LDA #$03                    ; C38B
    STA $03                     ; C38D
    LDA #$10                    ; C38F
    STA $06                     ; C391
    LDA #$02                    ; C393
    STA $07                     ; C395
    LDA #$00                    ; C397
    STA $04                     ; C399
    LDA #$04                    ; C39B
    STA $05                     ; C39D
    LDA #$40                    ; C39F
    STA $02                     ; C3A1
    LDA #$03                    ; C3A3
    STA $03                     ; C3A5
    LDA #$10                    ; C3A7
    STA $06                     ; C3A9
    LDA #$02                    ; C3AB
    STA $07                     ; C3AD
    JSR EndFrame                ; C3AF
    LDA #$10                    ; C3B2
    STA $04                     ; C3B4
    LDA #$04                    ; C3B6
    STA $05                     ; C3B8
    LDA #$50                    ; C3BA
    STA $02                     ; C3BC
    LDA #$03                    ; C3BE
    STA $03                     ; C3C0
    LDA #$10                    ; C3C2
    STA $06                     ; C3C4
    LDA #$02                    ; C3C6
    STA $07                     ; C3C8
    LDA #$10                    ; C3CA
    STA $04                     ; C3CC
    LDA #$04                    ; C3CE
    STA $05                     ; C3D0
    LDA #$50                    ; C3D2
    STA $02                     ; C3D4
    LDA #$03                    ; C3D6
    STA $03                     ; C3D8
    LDA #$10                    ; C3DA
    STA $06                     ; C3DC
    LDA #$02                    ; C3DE
    STA $07                     ; C3E0
LC3E2:
    JSR EndFrame                ; C3E2
    LDA PadPressed              ; C3E5
    AND #$80                    ; C3E7
    BNE LC3EE                   ; C3E9
    JMP LC36B                   ; C3EB
LC3EE:
    LDA #$FE                    ; C3EE
    STA SndRequest              ; C3F0
    JSR ClearScreenFrame        ; C3F3
    RTS                         ; C3F6
RunCategoryScreen:
    LDA #$00                    ; C3F7
    STA StageStartScrollY       ; C3F9
    LDA #$00                    ; C3FB
    STA StageStartScrollX       ; C3FD
    LDA #$02                    ; C3FF
    JSR LoadStageNumber         ; C401
    JSR EndFrameWithPalette     ; C404
    LDA #$10                    ; C407
    STA SndRequest              ; C409
LC40C:
    JSR JmpClrACTFun            ; C40C
    JSR JmpBiosKeyFun           ; C40F
    LDA PadPressed              ; C412
    AND #$08                    ; C414
    BEQ LC424                   ; C416
    DEC CategoryIndex           ; C418
    LDA CategoryIndex           ; C41A
    CMP #$FF                    ; C41C
    BNE LC424                   ; C41E
    LDA #$04                    ; C420
    STA CategoryIndex           ; C422
LC424:
    LDA PadPressed              ; C424
    AND #$04                    ; C426
    BEQ LC436                   ; C428
    INC CategoryIndex           ; C42A
    LDA CategoryIndex           ; C42C
    CMP #$05                    ; C42E
    BNE LC436                   ; C430
    LDA #$00                    ; C432
    STA CategoryIndex           ; C434
LC436:
    LDX #$00                    ; C436
LC438:
    LDY #$00                    ; C438
    CPX CategoryIndex           ; C43A
    BEQ LC440                   ; C43C
    LDY #$02                    ; C43E
LC440:
    LDA LC489,Y                 ; C440
    STA $04                     ; C443
    LDA LC48A,Y                 ; C445
    STA $05                     ; C448
    TXA                         ; C44A
    ASL A                       ; C44B
    TAY                         ; C44C
    LDA LC489,Y                 ; C44D
    STA $02                     ; C450
    LDA LC48A,Y                 ; C452
    STA $03                     ; C455
    LDA #$02                    ; C457
    STA $06                     ; C459
    LDA #$02                    ; C45B
    STA $07                     ; C45D
    JSR QueueScreenBlock        ; C45F
    INX                         ; C462
    CPX #$05                    ; C463
    BNE LC438                   ; C465
    JSR EndFrame                ; C467
    LDA PadPressed              ; C46A
    AND #$80                    ; C46C
    BNE LC478                   ; C46E
    LDA CategoryIndex           ; C470
    STA SavedCategory           ; C472
    JMP LC40C                   ; C475
LC478:
    JSR ClearScreenFrame        ; C478
    LDA #$00                    ; C47B
    STA ReturnToList            ; C47D
    JSR SetWarmBootSignature    ; C480
    LDA CategoryIndex           ; C483
    STA SavedCategory           ; C485
    RTS                         ; C488
LC489:
; data region $07C489-$07C489 (table): bank 03E $C489: low byte of word 0 ($0109) of the word table $C489, read by LDA $C489,Y at $C440 (Y = 0 when $CC is 0, else 2) and at $C44D with Y = X * 2 = 0 (LDX #$00 at $C436), each followed by LDA $C48A,Y for the high byte ($C445, $C452), which recordings read; its own CPU-read flag is the discarded read after the RTS at $C488
    .byte $09
LC48A:
    .byte $01,$69,$01,$C9,$01,$29,$02,$89,$02
; data region $07C493-$07C494 (unused): sixth word ($02E9) of the screen-address table at $C489, which is read with Y = 0 or 2 and with Y = category * 2 for the five categories (LDA $C489,Y / $C48A,Y at $C440-$C452, X 0-4, CategoryIndex wraps at 5), so only words 0-4 are read
    .byte $E9,$02
CategoryFirstEntry:
    .byte $00,$05,$09,$0F,$13
CategoryEntryCount:
    .byte $05,$04,$06,$04,$1F
LC49F:
    .byte $08,$08,$08,$08,$08
RunGameList:
    LDA #$00                    ; C4A4
    STA ReturnToList            ; C4A6
    JSR SetWarmBootSignature    ; C4A9
    LDY CategoryIndex           ; C4AC
    LDA CategoryFirstEntry,Y    ; C4AE
    STA CategoryFirstGame       ; C4B1
    LDA CategoryEntryCount,Y    ; C4B3
    STA CategoryGameCount       ; C4B6
    LDA LC49F,Y                 ; C4B8
    STA ListPageSize            ; C4BB
    LDA #$00                    ; C4BD
    STA StageStartScrollY       ; C4BF
    LDA #$00                    ; C4C1
    STA StageStartScrollX       ; C4C3
    LDA #$03                    ; C4C5
    JSR LoadStageNumber         ; C4C7
    JSR DrawGameListPage        ; C4CA
    JSR EndFrameWithPalette     ; C4CD
    LDA #$10                    ; C4D0
    STA SndRequest              ; C4D2
LC4D5:
    JSR JmpClrACTFun            ; C4D5
    JSR JmpBiosKeyFun           ; C4D8
    LDA PadPressed              ; C4DB
    AND #$24                    ; C4DD
    BEQ LC4ED                   ; C4DF
    INC ListCursor              ; C4E1
    LDA ListCursor              ; C4E3
    CMP CategoryGameCount       ; C4E5
    BNE LC4ED                   ; C4E7
    LDA #$00                    ; C4E9
    STA ListCursor              ; C4EB
LC4ED:
    LDA PadPressed              ; C4ED
    AND #$08                    ; C4EF
    BEQ LC502                   ; C4F1
    DEC ListCursor              ; C4F3
    LDA ListCursor              ; C4F5
    CMP #$FF                    ; C4F7
    BNE LC502                   ; C4F9
    LDA CategoryGameCount       ; C4FB
    SEC                         ; C4FD
    SBC #$01                    ; C4FE
    STA ListCursor              ; C500
LC502:
    LDA PadPressed              ; C502
    AND #$01                    ; C504
    BEQ LC525                   ; C506
    LDA CategoryGameCount       ; C508
    SEC                         ; C50A
    SBC ListPageSize            ; C50B
    CMP ListCursor              ; C50D
    BCC LC525                   ; C50F
    LDA ListCursor              ; C511
    CLC                         ; C513
    ADC ListPageSize            ; C514
    STA ListCursor              ; C516
    LDA ListCursor              ; C518
    CMP CategoryGameCount       ; C51A
    BCC LC525                   ; C51C
    LDA CategoryGameCount       ; C51E
    SEC                         ; C520
    SBC #$01                    ; C521
    STA ListCursor              ; C523
LC525:
    LDA PadPressed              ; C525
    AND #$02                    ; C527
    BEQ LC53E                   ; C529
    LDA ListCursor              ; C52B
    CMP ListPageSize            ; C52D
    BCC LC53E                   ; C52F
    LDA ListCursor              ; C531
    SEC                         ; C533
    SBC ListPageSize            ; C534
    STA ListCursor              ; C536
    BCS LC53E                   ; C538
    LDA #$00                    ; C53A
    STA ListCursor              ; C53C
LC53E:
    LDA ListCursor              ; C53E
    CMP ListShownEntry          ; C540
    BEQ LC587                   ; C542
    LDA ListCursor              ; C544
    AND #$F8                    ; C546
    STA $0F                     ; C548
    LDA ListShownEntry          ; C54A
    AND #$F8                    ; C54C
    CMP $0F                     ; C54E
    BEQ LC569                   ; C550
    LDA ListShownEntry          ; C552
    AND #$07                    ; C554
    TAX                         ; C556
    LDY ListShownEntry          ; C557
    JSR DrawListRowPlain        ; C559
    JSR DrawGameNameB           ; C55C
    JSR DrawGameListPage        ; C55F
    LDA ListCursor              ; C562
    STA ListShownEntry          ; C564
    JMP LC587                   ; C566
LC569:
    LDA ListShownEntry          ; C569
    AND #$07                    ; C56B
    TAX                         ; C56D
    JSR DrawListRowPlain        ; C56E
    LDY ListShownEntry          ; C571
    JSR DrawGameNameB           ; C573
    LDA ListCursor              ; C576
    AND #$07                    ; C578
    TAX                         ; C57A
    JSR DrawListRowSelected     ; C57B
    LDY ListCursor              ; C57E
    JSR DrawGameNameA           ; C580
    LDA ListCursor              ; C583
    STA ListShownEntry          ; C585
LC587:
    JSR EndFrame                ; C587
    LDA PadPressed              ; C58A
    AND #$80                    ; C58C
    BNE LC593                   ; C58E
    JMP LC4D5                   ; C590
LC593:
    JSR ClearScreenFrame        ; C593
    LDA #$01                    ; C596
    STA ReturnToList            ; C598
    JSR SetWarmBootSignature    ; C59B
    LDA ListCursor              ; C59E
    STA SavedListCursor         ; C5A0
    CLC                         ; C5A3
    ADC CategoryFirstGame       ; C5A4
    TAY                         ; C5A6
    JMP LaunchSelectedGame      ; C5A7
; data region $07C5AA-$07C5AA (unused): code: a lone RTS after JMP LaunchSelectedGame at $C5A7; no branch, jump or pointer reaches it
    .byte $60
DrawListRowSelected:
    TXA                         ; C5AB
    ASL A                       ; C5AC
    TAY                         ; C5AD
    LDA #$04                    ; C5AE
    STA $04                     ; C5B0
    LDA #$04                    ; C5B2
    STA $05                     ; C5B4
    JMP DrawListRowBar          ; C5B6
DrawListRowBlank:
    TXA                         ; C5B9
    ASL A                       ; C5BA
    TAY                         ; C5BB
    LDA #$00                    ; C5BC
    STA $04                     ; C5BE
    LDA #$00                    ; C5C0
    STA $05                     ; C5C2
    JMP DrawListRowBar          ; C5C4
DrawListRowPlain:
    TXA                         ; C5C7
    ASL A                       ; C5C8
    TAY                         ; C5C9
    LDA LC621                   ; C5CA
    STA $04                     ; C5CD
    LDA LC622                   ; C5CF
    STA $05                     ; C5D2
DrawListRowBar:
    LDA $04                     ; C5D4
    STA NameTextPtr             ; C5D6
    LDA $05                     ; C5D8
    STA NameTextPtr+1           ; C5DA
    LDA LC621,Y                 ; C5DC
    STA $02                     ; C5DF
    STA NameRowPpuAddr          ; C5E1
    LDA LC622,Y                 ; C5E3
    STA $03                     ; C5E6
    STA NameRowPpuAddr+1        ; C5E8
    LDA #$0C                    ; C5EA
    STA $06                     ; C5EC
    LDA #$03                    ; C5EE
    STA $07                     ; C5F0
    JSR QueueScreenBlock        ; C5F2
    JSR EndFrame                ; C5F5
    LDA NameTextPtr             ; C5F8
    CLC                         ; C5FA
    ADC #$0C                    ; C5FB
    STA $04                     ; C5FD
    LDA NameTextPtr+1           ; C5FF
    ADC #$00                    ; C601
    STA $05                     ; C603
    LDA NameRowPpuAddr          ; C605
    CLC                         ; C607
    ADC #$0C                    ; C608
    STA $02                     ; C60A
    LDA NameRowPpuAddr+1        ; C60C
    ADC #$00                    ; C60E
    STA $03                     ; C610
    LDA #$0C                    ; C612
    STA $06                     ; C614
    LDA #$03                    ; C616
    STA $07                     ; C618
    JSR QueueScreenBlock        ; C61A
    JSR EndFrame                ; C61D
    RTS                         ; C620
LC621:
; data region $07C621-$07C621 (table): bank 03E $C621: low byte of word 0 ($0064) of the 8-word row address table $C621, read with a fixed address by LDA $C621 at $C5CA (executed in recordings, followed by LDA $C622 at $C5CF) and by LDA $C621,Y at $C5DC and $C66E with Y = X * 2; its own CPU-read flag is the discarded read after the RTS at $C620
    .byte $64
LC622:
    .byte $00,$C4,$00,$24,$01,$84,$01,$E4,$01,$44,$02,$A4,$02,$04,$03
LC631:
    JSR EndFrame                ; C631
    RTS                         ; C634
DrawGameNameA:
    TYA                         ; C635
    CLC                         ; C636
    ADC CategoryFirstGame       ; C637
    TAY                         ; C639
    LDA MenuOrderToGame,Y       ; C63A
    TAY                         ; C63D
    LDA #$40                    ; C63E
    STA FontBase                ; C640
    LDA #$05                    ; C642
    STA FontBase+1              ; C644
    JMP DrawGameName            ; C646
DrawGameNameB:
    TYA                         ; C649
    CLC                         ; C64A
    ADC CategoryFirstGame       ; C64B
    TAY                         ; C64D
    LDA MenuOrderToGame,Y       ; C64E
    TAY                         ; C651
    LDA #$80                    ; C652
    STA FontBase                ; C654
    LDA #$04                    ; C656
    STA FontBase+1              ; C658
DrawGameName:
    LDA #$00                    ; C65A
    STA NameColumn              ; C65C
    TYA                         ; C65E
    ASL A                       ; C65F
    TAY                         ; C660
    LDA GameNamePointers,Y      ; C661
    STA NameTextPtr             ; C664
    LDA GameNamePointers+1,Y    ; C666
    STA NameTextPtr+1           ; C669
    TXA                         ; C66B
    ASL A                       ; C66C
    TAY                         ; C66D
    LDA LC621,Y                 ; C66E
    CLC                         ; C671
    ADC #$04                    ; C672
    STA NameRowPpuAddr          ; C674
    LDA LC622,Y                 ; C676
    STA NameRowPpuAddr+1        ; C679
    LDY #$00                    ; C67B
LC67D:
    LDA (NameTextPtr),Y         ; C67D
    BEQ LC631                   ; C67F
    CMP #$20                    ; C681
    BNE LC696                   ; C683
    INY                         ; C685
    LDA (NameTextPtr),Y         ; C686
    CMP #$61                    ; C688
    BCS LC690                   ; C68A
    CMP #$41                    ; C68C
    BCS LC67D                   ; C68E
LC690:
    DEY                         ; C690
    LDA #$7B                    ; C691
    JMP LC6C0                   ; C693
LC696:
    CMP #$27                    ; C696
    BNE LC69F                   ; C698
    LDA #$7C                    ; C69A
    JMP LC6C0                   ; C69C
LC69F:
    CMP #$2D                    ; C69F
    BNE LC6A8                   ; C6A1
    LDA #$7D                    ; C6A3
    JMP LC6C0                   ; C6A5
LC6A8:
    CMP #$2E                    ; C6A8
    BNE LC6B1                   ; C6AA
    LDA #$7E                    ; C6AC
    JMP LC6C0                   ; C6AE
LC6B1:
    CMP #$30                    ; C6B1
    BNE LC6BA                   ; C6B3
    LDA #$7F                    ; C6B5
    JMP LC6C0                   ; C6B7
LC6BA:
    CMP #$31                    ; C6BA
    BNE LC6C0                   ; C6BC
    LDA #$80                    ; C6BE
LC6C0:
    JSR DrawNameCharacter       ; C6C0
    TYA                         ; C6C3
    AND #$03                    ; C6C4
    BNE LC6CB                   ; C6C6
    JSR EndFrame                ; C6C8
LC6CB:
    INY                         ; C6CB
    BNE LC67D                   ; C6CC
    JSR EndFrame                ; C6CE
    RTS                         ; C6D1
DrawNameCharacter:
    CMP #$61                    ; C6D2
    BCC LC701                   ; C6D4
    SEC                         ; C6D6
    SBC #$61                    ; C6D7
    CLC                         ; C6D9
    ADC #$80                    ; C6DA
    ADC FontBase                ; C6DC
    STA $04                     ; C6DE
    LDA FontBase+1              ; C6E0
    ADC #$00                    ; C6E2
    STA $05                     ; C6E4
    LDA NameColumn              ; C6E6
    CLC                         ; C6E8
    ADC NameRowPpuAddr          ; C6E9
    STA $02                     ; C6EB
    LDA NameRowPpuAddr+1        ; C6ED
    ADC #$00                    ; C6EF
    STA $03                     ; C6F1
    LDA #$01                    ; C6F3
    STA $06                     ; C6F5
    LDA #$02                    ; C6F7
    STA $07                     ; C6F9
    JSR QueueScreenBlock        ; C6FB
    INC NameColumn              ; C6FE
    RTS                         ; C700
LC701:
    CMP #$41                    ; C701
    BCC LC744                   ; C703
    SEC                         ; C705
    SBC #$41                    ; C706
    STA $0F                     ; C708
    LDA $0F                     ; C70A
    AND #$0F                    ; C70C
    ASL A                       ; C70E
    STA $00                     ; C70F
    LDA $0F                     ; C711
    AND #$F0                    ; C713
    ASL A                       ; C715
    ASL A                       ; C716
    STA $01                     ; C717
    LDA $00                     ; C719
    CLC                         ; C71B
    ADC $01                     ; C71C
    ADC FontBase                ; C71E
    STA $04                     ; C720
    LDA FontBase+1              ; C722
    ADC #$00                    ; C724
    STA $05                     ; C726
    LDA NameColumn              ; C728
    CLC                         ; C72A
    ADC NameRowPpuAddr          ; C72B
    STA $02                     ; C72D
    LDA NameRowPpuAddr+1        ; C72F
    ADC #$00                    ; C731
    STA $03                     ; C733
    LDA #$02                    ; C735
    STA $06                     ; C737
    LDA #$02                    ; C739
    STA $07                     ; C73B
    JSR QueueScreenBlock        ; C73D
    INC NameColumn              ; C740
    INC NameColumn              ; C742
LC744:
    RTS                         ; C744
DrawGameListPage:
    LDA ListCursor              ; C745
    AND #$F8                    ; C747
    STA ListShownEntry          ; C749
    LDX #$00                    ; C74B
LC74D:
    LDA ListShownEntry          ; C74D
    CMP CategoryGameCount       ; C74F
    BCC LC759                   ; C751
    JSR DrawListRowBlank        ; C753
    JMP LC772                   ; C756
LC759:
    LDA ListShownEntry          ; C759
    CMP ListCursor              ; C75B
    BNE LC76A                   ; C75D
    JSR DrawListRowSelected     ; C75F
    LDY ListShownEntry          ; C762
    JSR DrawGameNameA           ; C764
    JMP LC772                   ; C767
LC76A:
    JSR DrawListRowPlain        ; C76A
    LDY ListShownEntry          ; C76D
    JSR DrawGameNameB           ; C76F
LC772:
    INC ListShownEntry          ; C772
    INX                         ; C774
    CPX #$08                    ; C775
    BNE LC74D                   ; C777
    LDA ListCursor              ; C779
    STA ListShownEntry          ; C77B
    RTS                         ; C77D
; data region $07C77E-$07C77E (unused): code: bank 03E $C77E, an RTS after the RTS at $C77D that ends the game list drawer (the region at $07C77F is a third RTS, and the uncalled routine $C780 follows); nothing reaches it: no JSR/JMP operand, branch, jump table word or lo/hi immediate pair for $C77E in the menu's code banks; its only CPU-read flag is the discarded read after the RTS at $C77D
    .byte $60
; data region $07C77F-$07C77F (unused): code: a third RTS, after the RTS at $C77D that ends the game list drawer and the second one at $C77E (which has its own line); nothing reaches it
    .byte $60
; data region $07C780-$07C7B4 (unused): code: a routine at $C780 (to RTS at $C7B4) that turns the map scroller on (MapScrollRequest $8B = $80) and sets its speeds from the held pad ($36): right/left give MapSpeedX $83 = +2/-2, down/up give MapSpeedY $82 = +2/-2, a d-pad map scroll left from the game template; no JSR/JMP or pointer to $C780 in the code banks (one word hit in graphics bank 006)
    .byte $A9,$00,$85,$82,$A9,$00,$85,$83,$A9,$80,$85,$8B,$A5,$36,$29,$01
    .byte $F0,$04,$A9,$02,$85,$83,$A5,$36,$29,$02,$F0,$04,$A9,$FE,$85,$83
    .byte $A5,$36,$29,$04,$F0,$04,$A9,$02,$85,$82,$A5,$36,$29,$08,$F0,$04
    .byte $A9,$FE,$85,$82,$60
; data region $07C7B5-$07C7C7 (unused): code: LDA RandomSeed / AND #$03 / JSR JumpTableA ($D013) with four entries $C7C4-$C7C7, each a plain RTS (the empty template state dispatcher); no JSR/JMP or pointer to $C7B5, and the four RTS are reached only through it
    .byte $A5,$40,$29,$03,$20,$13,$D0,$C4,$C7,$C5,$C7,$C6,$C7,$C7,$C7,$60
    .byte $60,$60,$60
DrawVersionDigits:
    LDY #$00                    ; C7C8
LC7CA:
    LDA LE001,Y                 ; C7CA
    STA $04                     ; C7CD
    LDA #$00                    ; C7CF
    STA $05                     ; C7D1
    TYA                         ; C7D3
    CLC                         ; C7D4
    ADC #$70                    ; C7D5
    STA $02                     ; C7D7
    LDA #$00                    ; C7D9
    STA $03                     ; C7DB
    LDA #$01                    ; C7DD
    STA $06                     ; C7DF
    LDA #$01                    ; C7E1
    STA $07                     ; C7E3
    JSR QueueScreenBlock        ; C7E5
    INY                         ; C7E8
    CPY #$08                    ; C7E9
    BNE LC7CA                   ; C7EB
    JSR EndFrame                ; C7ED
    RTS                         ; C7F0
DrawRamTestResult:
    JSR SetRamTestResult        ; C7F1
    LDA ScreenStep              ; C7F4
    ASL A                       ; C7F6
    ASL A                       ; C7F7
    CLC                         ; C7F8
    ADC #$18                    ; C7F9
    STA $04                     ; C7FB
    LDA #$00                    ; C7FD
    STA $05                     ; C7FF
    LDA #$F2                    ; C801
    STA $02                     ; C803
    LDA #$00                    ; C805
    STA $03                     ; C807
    LDA #$04                    ; C809
    STA $06                     ; C80B
    LDA #$01                    ; C80D
    STA $07                     ; C80F
    JSR QueueScreenBlock        ; C811
    JSR EndFrame                ; C814
    RTS                         ; C817
DrawPadButtons:
    LDA PadHeld                 ; C818
    STA Pad1ButtonBits          ; C81A
    LDA PadHeld2                ; C81C
    STA Pad2ButtonBits          ; C81E
    LDY #$00                    ; C820
LC822:
    JSR DrawPad1Button          ; C822
    INY                         ; C825
    CPY #$08                    ; C826
    BNE LC822                   ; C828
    LDY #$00                    ; C82A
LC82C:
    JSR DrawPad2Button          ; C82C
    INY                         ; C82F
    CPY #$08                    ; C830
    BNE LC82C                   ; C832
    RTS                         ; C834
DrawPad1Button:
    LSR Pad1ButtonBits          ; C835
    BCC LC85C                   ; C837
    TYA                         ; C839
    ASL A                       ; C83A
    TAX                         ; C83B
    LDA LC8C9,X                 ; C83C
    STA $04                     ; C83F
    LDA LC8CA,X                 ; C841
    STA $05                     ; C844
    LDA LC8D9,X                 ; C846
    STA $02                     ; C849
    LDA LC8DA,X                 ; C84B
    STA $03                     ; C84E
    LDA #$01                    ; C850
    STA $06                     ; C852
    LDA #$01                    ; C854
    STA $07                     ; C856
    JSR QueueScreenBlock        ; C858
    RTS                         ; C85B
LC85C:
    TYA                         ; C85C
    ASL A                       ; C85D
    TAX                         ; C85E
    LDA LC8D9,X                 ; C85F
    STA $04                     ; C862
    LDA LC8DA,X                 ; C864
    STA $05                     ; C867
    LDA LC8D9,X                 ; C869
    STA $02                     ; C86C
    LDA LC8DA,X                 ; C86E
    STA $03                     ; C871
    LDA #$01                    ; C873
    STA $06                     ; C875
    LDA #$01                    ; C877
    STA $07                     ; C879
    JSR QueueScreenBlock        ; C87B
    RTS                         ; C87E
DrawPad2Button:
    LSR Pad2ButtonBits          ; C87F
    BCC LC8A6                   ; C881
    TYA                         ; C883
    ASL A                       ; C884
    TAX                         ; C885
    LDA LC8C9,X                 ; C886
    STA $04                     ; C889
    LDA LC8CA,X                 ; C88B
    STA $05                     ; C88E
    LDA LC8E9,X                 ; C890
    STA $02                     ; C893
    LDA LC8EA,X                 ; C895
    STA $03                     ; C898
    LDA #$01                    ; C89A
    STA $06                     ; C89C
    LDA #$01                    ; C89E
    STA $07                     ; C8A0
    JSR QueueScreenBlock        ; C8A2
    RTS                         ; C8A5
LC8A6:
    TYA                         ; C8A6
    ASL A                       ; C8A7
    TAX                         ; C8A8
    LDA LC8E9,X                 ; C8A9
    STA $04                     ; C8AC
    LDA LC8EA,X                 ; C8AE
    STA $05                     ; C8B1
    LDA LC8E9,X                 ; C8B3
    STA $02                     ; C8B6
    LDA LC8EA,X                 ; C8B8
    STA $03                     ; C8BB
    LDA #$01                    ; C8BD
    STA $06                     ; C8BF
    LDA #$01                    ; C8C1
    STA $07                     ; C8C3
    JSR QueueScreenBlock        ; C8C5
    RTS                         ; C8C8
LC8C9:
; data region $07C8C9-$07C8C9 (table): bank 03E $C8C9: low byte of word 0 ($0010) of the word table $C8C9, read by LDA $C8C9,X at $C83C and $C886 with X = Y * 2 for each set bit Y = 0-7 of the pad bytes copied to $D1/$D2 (loops at $C820-$C834, LSR $D1 / LSR $D2), each followed by LDA $C8CA,X for the high byte ($C841, $C88B), which recordings read; its own CPU-read flag is the discarded read after the RTS at $C8C8
    .byte $10
LC8CA:
    .byte $00,$11,$00,$12,$00,$13,$00,$14,$00,$15,$00,$16,$00,$17,$00
LC8D9:
    .byte $E4
LC8DA:
    .byte $01,$E2,$01,$03,$02,$C3,$01,$07,$02,$09,$02,$CD,$01,$CB,$01
LC8E9:
    .byte $F4
LC8EA:
    .byte $01,$F2,$01,$13,$02,$D3,$01,$17,$02,$19,$02,$DD,$01,$DB,$01
SetRamTestResult:
    LDA #$01                    ; C8F9
    STA ScreenStep              ; C8FB
    RTS                         ; C8FD
CheckWarmBootSignature:
; RAM $0FFC-$0FFF = 00 55 AA FF marks a warm boot (returning from a game)
    LDA WarmBootSignature       ; C8FE
    CMP #$00                    ; C901
    BNE LC918                   ; C903
    LDA WarmBootSignature+1     ; C905
    CMP #$55                    ; C908
    BNE LC918                   ; C90A
    LDA WarmBootSignature+2     ; C90C
    CMP #$AA                    ; C90F
    BNE LC918                   ; C911
    LDA WarmBootSignature+3     ; C913
    CMP #$FF                    ; C916
LC918:
    RTS                         ; C918
SetWarmBootSignature:
    LDA #$00                    ; C919
    STA WarmBootSignature       ; C91B
    LDA #$55                    ; C91E
    STA WarmBootSignature+1     ; C920
    LDA #$AA                    ; C923
    STA WarmBootSignature+2     ; C925
    LDA #$FF                    ; C928
    STA WarmBootSignature+3     ; C92A
    RTS                         ; C92D
LcdInit:
; bit-bangs two bytes ($0A, $AE) to the LCD controller through $4112/$4113 (inferred)
    LDA #$00                    ; C92E
    STA VT_412C                 ; C930
    LDA #$05                    ; C933
    STA VT_4113                 ; C935
    LDA #$0A                    ; C938
    JSR LcdSendByte             ; C93A
    LDA #$57                    ; C93D
    STA VT_4113                 ; C93F
    LDA #$AE                    ; C942
    JSR LcdSendByte             ; C944
    LDA #$01                    ; C947
    STA VT_412C                 ; C949
    RTS                         ; C94C
LcdSendByte:
    STA VT_4112                 ; C94D
    ASL A                       ; C950
    STA VT_4112                 ; C951
    ASL A                       ; C954
    STA VT_4112                 ; C955
    ASL A                       ; C958
    STA VT_4112                 ; C959
    ASL A                       ; C95C
    STA VT_4112                 ; C95D
    ASL A                       ; C960
    STA VT_4112                 ; C961
    ASL A                       ; C964
    STA VT_4112                 ; C965
    ASL A                       ; C968
    STA VT_4112                 ; C969
    RTS                         ; C96C
GameNamePointers:
; pointers to the 50 game names, indexed by game (launch-table) number
; data region $07C96D-$07C96D (table): bank 03E $C96D: low byte of word 0 ($C9D1, the name "Motor Rally") of the game name pointer table $C96D, read by LDA $C96D,Y at $C661 with Y = name number * 2 (the number from the list $CC06, $C64E-$C660), followed by LDA $C96E,Y for the high byte at $C666, which recordings read; its own CPU-read flag is the discarded read after the RTS at $C96C
    .addr LC9D1                 ; C96D
    .addr LC9DD                 ; C96F
    .addr LC9EA                 ; C971
    .addr LC9F2                 ; C973
    .addr LC9FF                 ; C975
    .addr LCA09                 ; C977
    .addr LCA13                 ; C979
    .addr LCA23                 ; C97B
    .addr LCA32                 ; C97D
    .addr LCA3A                 ; C97F
    .addr LCA4D                 ; C981
    .addr LCA58                 ; C983
    .addr LCA5E                 ; C985
    .addr LCA69                 ; C987
    .addr LCA6E                 ; C989
    .addr LCA7A                 ; C98B
    .addr LCA8D                 ; C98D
    .addr LCA9F                 ; C98F
    .addr LCAAB                 ; C991
    .addr LCAB8                 ; C993
    .addr LCAC2                 ; C995
    .addr LCACB                 ; C997
    .addr LCAD8                 ; C999
    .addr LCAE3                 ; C99B
    .addr LCAF1                 ; C99D
    .addr LCAF7                 ; C99F
    .addr LCB03                 ; C9A1
    .addr LCB0F                 ; C9A3
    .addr LCB1D                 ; C9A5
    .addr LCB26                 ; C9A7
    .addr LCB2D                 ; C9A9
    .addr LCB38                 ; C9AB
    .addr LCB43                 ; C9AD
    .addr LCB4B                 ; C9AF
    .addr LCB56                 ; C9B1
    .addr LCB62                 ; C9B3
    .addr LCB71                 ; C9B5
    .addr LCB7E                 ; C9B7
    .addr LCB8C                 ; C9B9
    .addr LCB98                 ; C9BB
    .addr LCBA2                 ; C9BD
    .addr LCBAF                 ; C9BF
    .addr LCBB6                 ; C9C1
    .addr LCBBC                 ; C9C3
    .addr LCBC5                 ; C9C5
    .addr LCBD3                 ; C9C7
    .addr LCBDF                 ; C9C9
    .addr LCBE8                 ; C9CB
    .addr LCBF2                 ; C9CD
    .addr LCBFB                 ; C9CF
LC9D1:
    .byte $4D,$6F,$74,$6F,$72,$20,$52,$61,$6C,$6C,$79,$00
LC9DD:
    .byte $42,$61,$6E,$64,$69,$74,$20,$52,$61,$63,$65,$72,$00
LC9EA:
    .byte $41,$69,$72,$20,$57,$61,$72,$00
LC9F2:
    .byte $52,$69,$76,$65,$72,$20,$52,$61,$63,$69,$6E,$67,$00
LC9FF:
    .byte $50,$69,$70,$65,$6C,$69,$6E,$65,$73,$00
LCA09:
    .byte $53,$70,$69,$6E,$20,$42,$61,$6C,$6C,$00
LCA13:
    .byte $42,$75,$74,$74,$65,$72,$66,$6C,$79,$20,$43,$61,$74,$63,$68,$00
LCA23:
    .byte $42,$69,$72,$64,$20,$44,$72,$6F,$70,$70,$69,$6E,$67,$73,$00
LCA32:
    .byte $47,$6F,$20,$42,$61,$6C,$6C,$00
LCA3A:
    .byte $45,$61,$72,$74,$68,$27,$73,$73,$74,$61,$72,$66,$69,$67,$68,$74
    .byte $65,$72,$00
LCA4D:
    .byte $46,$69,$72,$65,$20,$46,$69,$67,$68,$74,$00
LCA58:
    .byte $46,$75,$6E,$67,$69,$00
LCA5E:
    .byte $51,$75,$69,$63,$6B,$20,$53,$68,$6F,$74,$00
LCA69:
    .byte $4C,$65,$61,$70,$00
LCA6E:
    .byte $53,$6B,$79,$20,$46,$69,$67,$68,$74,$65,$72,$00
LCA7A:
    .byte $52,$6F,$61,$64,$20,$52,$61,$63,$65,$00
; data region $07CA84-$07CA8C (unused): text: the game name "Seaworld" with its $00 end, between "Road Race" ($CA7A) and "Matching Diamonds" ($CA8D); GameNamePointers ($C96D, 50 words) has no entry for $CA84 and no other word $CA84 or LDA/LDX/LDY pair points at it
    .byte $53,$65,$61,$77,$6F,$72,$6C,$64,$00
LCA8D:
    .byte $4D,$61,$74,$63,$68,$69,$6E,$67,$20,$44,$69,$61,$6D,$6F,$6E,$64
    .byte $73,$00
LCA9F:
    .byte $50,$61,$64,$64,$6C,$65,$20,$42,$61,$6C,$6C,$00
LCAAB:
    .byte $53,$6D,$61,$72,$74,$20,$4D,$6F,$6E,$6B,$65,$79,$00
LCAB8:
    .byte $46,$75,$6E,$20,$4D,$6F,$76,$65,$73,$00
LCAC2:
    .byte $50,$6F,$6F,$6C,$20,$50,$72,$6F,$00
LCACB:
    .byte $47,$65,$74,$20,$69,$74,$20,$52,$69,$67,$68,$74,$00
LCAD8:
    .byte $53,$6D,$61,$73,$68,$20,$42,$61,$6C,$6C,$00
LCAE3:
    .byte $57,$61,$6B,$65,$20,$74,$68,$65,$20,$42,$61,$62,$79,$00
LCAF1:
    .byte $47,$6C,$6F,$62,$73,$00
LCAF7:
    .byte $46,$72,$65,$65,$20,$54,$68,$72,$6F,$77,$73,$00
LCB03:
    .byte $43,$68,$75,$63,$6B,$20,$48,$6F,$6C,$65,$73,$00
LCB0F:
    .byte $53,$70,$61,$63,$65,$20,$53,$68,$6F,$6F,$74,$65,$72,$00
LCB1D:
    .byte $52,$69,$63,$6F,$63,$68,$65,$74,$00
LCB26:
    .byte $42,$6F,$75,$6E,$63,$65,$00
LCB2D:
    .byte $42,$69,$72,$64,$20,$43,$72,$61,$7A,$65,$00
LCB38:
    .byte $50,$61,$74,$63,$68,$27,$6E,$20,$47,$6F,$00
LCB43:
    .byte $47,$6F,$20,$42,$61,$6E,$67,$00
LCB4B:
    .byte $52,$6F,$61,$64,$20,$57,$6F,$72,$6B,$73,$00
LCB56:
    .byte $45,$67,$67,$20,$43,$61,$74,$63,$68,$65,$72,$00
LCB62:
    .byte $44,$72,$6F,$70,$20,$61,$6E,$64,$20,$53,$74,$6F,$63,$6B,$00
LCB71:
    .byte $54,$61,$72,$67,$65,$74,$20,$53,$68,$6F,$6F,$74,$00
LCB7E:
    .byte $44,$72,$61,$67,$6F,$6E,$27,$73,$20,$54,$61,$69,$6C,$00
LCB8C:
    .byte $46,$6C,$79,$69,$6E,$67,$20,$46,$69,$73,$68,$00
LCB98:
    .byte $42,$75,$6C,$6C,$73,$2D,$65,$79,$65,$00
LCBA2:
    .byte $47,$72,$6F,$77,$20,$61,$6E,$64,$20,$4D,$6F,$77,$00
LCBAF:
    .byte $4A,$65,$77,$65,$6C,$73,$00
LCBB6:
    .byte $50,$61,$69,$6E,$74,$00
LCBBC:
    .byte $52,$6F,$61,$64,$20,$41,$63,$65,$00
LCBC5:
    .byte $53,$65,$61,$20,$44,$65,$73,$74,$72,$6F,$79,$65,$72,$00
LCBD3:
    .byte $53,$6B,$79,$20,$4D,$69,$73,$73,$69,$6F,$6E,$00
LCBDF:
    .byte $53,$75,$72,$66,$73,$20,$55,$70,$00
LCBE8:
    .byte $4C,$61,$77,$6E,$20,$47,$65,$6D,$73,$00
LCBF2:
    .byte $52,$61,$69,$6E,$62,$6F,$77,$73,$00
LCBFB:
    .byte $53,$75,$62,$20,$48,$75,$6E,$74,$65,$72,$00
MenuOrderToGame:
; menu position -> game number; categories are consecutive slices (CategoryFirstEntry/Count)
    .byte $15,$2F,$0D,$21,$16,$01,$00,$2B,$0F,$02,$09,$0C,$0E,$1B,$31,$27
    .byte $19,$2E,$24,$1E,$07,$1D,$06,$1A,$25,$23,$22,$0A,$26,$0B,$18,$08
    .byte $20,$28,$29,$10,$13,$11,$2A,$1F,$04,$14,$30,$1C,$03,$2C,$2D,$12
    .byte $05,$17
LaunchSubGame:
; launch tables: 8 parallel arrays of 50 bytes, pushed to the stack by LaunchSelectedGame and popped by LaunchStub. Sub-game numbers used: 0-3, 5-9; 4 is never listed (docs/unused.md)
    .byte $01,$00,$03,$02,$06,$09,$05,$07,$08,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00
; data region $07CC69-$07CC69 (table): entry 0 (game 0) of LaunchSubGame ($CC69), read by LDA LaunchSubGame,Y at $CE6B with Y = game number from MenuOrderToGame (game 0, Motor Rally, is at menu position 6); no recording launched game 0
    .byte $00
LaunchChrBase:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$18,$08,$20,$24,$28,$2C
    .byte $30,$34,$38,$3C,$40,$44,$48,$4A,$4C,$4E,$50,$52,$54,$56,$58,$5A
    .byte $5C,$5E,$60,$62,$64,$66,$68,$6A,$6C,$6E,$70,$72,$74,$76,$78,$7A
    .byte $7C
; data region $07CC9B-$07CC9B (table): entry 0 (game 0) of LaunchChrBase ($CC9B), read by LDA LaunchChrBase,Y at $CE6F with Y = game number (game 0 at menu position 6); no recording launched game 0
    .byte $7E
LaunchReg2018:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$10,$00,$20,$20,$20,$20
    .byte $30,$30,$30,$30,$40,$40,$40,$40,$40,$40,$50,$50,$50,$50,$50,$50
    .byte $50,$50,$60,$60,$60,$60,$60,$60,$60,$60,$70,$70,$70,$70,$70,$70
    .byte $70
; data region $07CCCD-$07CCCD (table): entry 0 (game 0) of LaunchReg2018 ($CCCD), read by LDA LaunchReg2018,Y at $CE73 with Y = game number; no recording launched game 0
    .byte $70
LaunchReg201A:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00
; data region $07CCFF-$07CCFF (table): entry 0 (game 0) of LaunchReg201A ($CCFF), read by LDA LaunchReg201A,Y at $CE77 with Y = game number; no recording launched game 0
    .byte $00
LaunchReg410A:
    .byte $10,$10,$10,$10,$10,$10,$10,$10,$10,$40,$60,$20,$80,$90,$A0,$B0
    .byte $C0,$D0,$E0,$F0,$00,$10,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68
    .byte $70,$78,$80,$88,$90,$98,$A0,$A8,$B0,$B8,$C0,$C8,$D0,$D8,$E0,$E8
    .byte $F0
; data region $07CD31-$07CD31 (table): entry 0 (game 0) of LaunchReg410A ($CD31), read by LDA LaunchReg410A,Y at $CE7B with Y = game number; no recording launched game 0
    .byte $F8
LaunchReg410B:
    .byte $02,$02,$02,$02,$02,$02,$02,$02,$02,$09,$09,$0A,$0A,$0A,$0A,$0A
    .byte $0A,$0A,$0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
    .byte $0B
; data region $07CD63-$07CD63 (table): entry 0 (game 0) of LaunchReg410B ($CD63), read by LDA LaunchReg410B,Y at $CE7F with Y = game number; no recording launched game 0
    .byte $0B
LaunchReg4106:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00
; data region $07CD95-$07CD95 (table): entry 0 (game 0) of LaunchReg4106 ($CD95), read by LDA LaunchReg4106,Y at $CE83 with Y = game number; no recording launched game 0
    .byte $00
LaunchReg4100:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10
    .byte $10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10,$10
    .byte $10
; data region $07CDC7-$07CDC7 (table): entry 0 (game 0) of LaunchReg4100 ($CDC7), read by LDA LaunchReg4100,Y at $CE87 with Y = game number; no recording launched game 0
    .byte $10
LaunchSelectedGame:
    LDA MenuOrderToGame,Y       ; CDC8
    TAY                         ; CDCB
    CLD                         ; CDCC
    SEI                         ; CDCD
    LDX #$FF                    ; CDCE
    TXS                         ; CDD0
    LDA #$00                    ; CDD1
    STA PPUCTRL                 ; CDD3
    STA PPUMASK                 ; CDD6
    STA PPUSCROLL               ; CDD9
    STA PPUSCROLL               ; CDDC
    STA VT_TIMER_IRQOFF         ; CDDF
    LDA #$00                    ; CDE2
    STA SND_CHN                 ; CDE4
    LDA #$C0                    ; CDE7
    STA JOY2                    ; CDE9
LCDEC:
    LDA PPUSTATUS               ; CDEC
    BMI LCDEC                   ; CDEF
LCDF1:
    LDA PPUSTATUS               ; CDF1
    BPL LCDF1                   ; CDF4
    LDA #$3F                    ; CDF6
    STA PPUADDR                 ; CDF8
    LDA #$00                    ; CDFB
    STA PPUADDR                 ; CDFD
    LDX #$00                    ; CE00
LCE02:
    LDA #$0E                    ; CE02
    STA PPUDATA                 ; CE04
    INX                         ; CE07
    BNE LCE02                   ; CE08
    LDA #$00                    ; CE0A
    LDX #$00                    ; CE0C
LCE0E:
    STA $00,X                   ; CE0E
    STA StackPageBuffer,X       ; CE10
    STA OAMSprites,X            ; CE13
    STA VramQueueBytes,X        ; CE16
    STA PaletteBytes,X          ; CE19
    STA SndMuteRequest,X        ; CE1C
    STA $0600,X                 ; CE1F
    STA $0700,X                 ; CE22
    STA $0800,X                 ; CE25
    STA $0900,X                 ; CE28
    STA $0A00,X                 ; CE2B
    STA $0B00,X                 ; CE2E
    STA $0C00,X                 ; CE31
    STA $0D00,X                 ; CE34
    STA $0E00,X                 ; CE37
    INX                         ; CE3A
    BNE LCE0E                   ; CE3B
    LDA #$00                    ; CE3D
    LDX #$00                    ; CE3F
LCE41:
    STA $0F00,X                 ; CE41
    INX                         ; CE44
    CPX #$F0                    ; CE45
    BNE LCE41                   ; CE47
    LDA #$00                    ; CE49
    STA PowerSwitchState        ; CE4B
    STA PowerPressTime          ; CE4E
    STA IdleTimer               ; CE51
    STA IdleTimer+1             ; CE54
    LDA #$00                    ; CE57
    STA PowerShortPress         ; CE59
    LDA #$00                    ; CE5C
    STA PowerSwitchArmed        ; CE5E
    LDA #$30                    ; CE61
    STA IdleLimit               ; CE63
    LDA #$2A                    ; CE66
    STA IdleLimit+1             ; CE68
    LDA LaunchSubGame,Y         ; CE6B
    PHA                         ; CE6E
    LDA LaunchChrBase,Y         ; CE6F
    PHA                         ; CE72
    LDA LaunchReg2018,Y         ; CE73
    PHA                         ; CE76
    LDA LaunchReg201A,Y         ; CE77
    PHA                         ; CE7A
    LDA LaunchReg410A,Y         ; CE7B
    PHA                         ; CE7E
    LDA LaunchReg410B,Y         ; CE7F
    PHA                         ; CE82
    LDA LaunchReg4106,Y         ; CE83
    PHA                         ; CE86
    LDA LaunchReg4100,Y         ; CE87
    PHA                         ; CE8A
    LDX #$00                    ; CE8B
LCE8D:
    LDA LaunchStub,X            ; CE8D
    STA StackPageBuffer,X       ; CE90
    INX                         ; CE93
    TXA                         ; CE94
    CLC                         ; CE95
    ADC #$9F                    ; CE96
    CMP #$F2                    ; CE98
    BNE LCE8D                   ; CE9A
    JMP StackPageBuffer         ; CE9C
LaunchStub:
    .byte $68,$8D,$00,$41,$68,$8D,$06,$41,$68,$8D,$0B,$41,$68,$8D,$0A,$41
    .byte $38,$E9,$02,$8D,$09,$41,$38,$E9,$01,$8D,$08,$41,$38,$E9,$01,$8D
    .byte $07,$41,$68,$8D,$1A,$20,$68,$8D,$18,$20,$A9,$00,$8D,$10,$20,$A9
    .byte $00,$8D,$16,$20,$A9,$02,$8D,$17,$20,$A9,$04,$8D,$12,$20,$A9,$05
    .byte $8D,$13,$20,$A9,$06,$8D,$14,$20,$A9,$07,$8D,$15,$20,$A2,$FF,$9A
    .byte $6C,$FC,$FF
RandomNext:
    LDA RandomSeed              ; CEF2
    ASL A                       ; CEF4
    ASL A                       ; CEF5
    STA $0F                     ; CEF6
    ASL A                       ; CEF8
    ASL A                       ; CEF9
    CLC                         ; CEFA
    ADC $0F                     ; CEFB
    SEC                         ; CEFD
    ADC RandomSeed              ; CEFE
    STA RandomSeed              ; CF00
    RTS                         ; CF02
CopyMemory:
    LDY #$00                    ; CF03
LCF05:
    LDA ($04),Y                 ; CF05
    STA ($02),Y                 ; CF07
    LDA $04                     ; CF09
    CLC                         ; CF0B
    ADC #$01                    ; CF0C
    STA $04                     ; CF0E
    LDA $05                     ; CF10
    ADC #$00                    ; CF12
    STA $05                     ; CF14
    LDA $02                     ; CF16
    CLC                         ; CF18
    ADC #$01                    ; CF19
    STA $02                     ; CF1B
    LDA $03                     ; CF1D
    ADC #$00                    ; CF1F
    STA $03                     ; CF21
    LDA $06                     ; CF23
    SEC                         ; CF25
    SBC #$01                    ; CF26
    STA $06                     ; CF28
    LDA $07                     ; CF2A
    SBC #$00                    ; CF2C
    STA $07                     ; CF2E
    LDA $06                     ; CF30
    ORA $07                     ; CF32
    BNE LCF05                   ; CF34
    RTS                         ; CF36
FillMemory:
    LDY #$00                    ; CF37
LCF39:
    LDA $00                     ; CF39
    STA ($02),Y                 ; CF3B
    LDA $02                     ; CF3D
    CLC                         ; CF3F
    ADC #$01                    ; CF40
    STA $02                     ; CF42
    LDA $03                     ; CF44
    ADC #$00                    ; CF46
    STA $03                     ; CF48
    LDA $06                     ; CF4A
    SEC                         ; CF4C
    SBC #$01                    ; CF4D
    STA $06                     ; CF4F
    LDA $07                     ; CF51
    SBC #$00                    ; CF53
    STA $07                     ; CF55
    LDA $06                     ; CF57
    ORA $07                     ; CF59
    BNE LCF39                   ; CF5B
    RTS                         ; CF5D
WaitNMI:
    LDA FrameCounter            ; CF5E
LCF60:
    CMP FrameCounter            ; CF60
    BEQ LCF60                   ; CF62
    RTS                         ; CF64
WaitVBlankStart:
    LDA PPUSTATUS               ; CF65
    BMI WaitVBlankStart         ; CF68
LCF6A:
    LDA PPUSTATUS               ; CF6A
    BPL LCF6A                   ; CF6D
    RTS                         ; CF6F
    .byte $AD,$02,$20,$10,$FB,$AD,$02,$20,$30,$FB,$60
UploadPalette:
    LDA PPUCTRL_Shadow          ; CF7B
    AND #$7F                    ; CF7D
    AND #$FB                    ; CF7F
    STA PPUCTRL                 ; CF81
    LDA #$3F                    ; CF84
    STA PPUADDR                 ; CF86
    LDA #$00                    ; CF89
    STA PPUADDR                 ; CF8B
    LDA #$0F                    ; CF8E
    STA VT_DMACTRL              ; CF90
    LDA #$04                    ; CF93
    STA OAMDMA                  ; CF95
    RTS                         ; CF98
UploadPaletteAlt:
    LDA PPUCTRL_Shadow          ; CF99
    AND #$7F                    ; CF9B
    AND #$FB                    ; CF9D
    STA PPUCTRL                 ; CF9F
    LDA #$3F                    ; CFA2
    STA PPUADDR                 ; CFA4
    LDA #$01                    ; CFA7
    STA PPUADDR                 ; CFA9
    LDA #$0F                    ; CFAC
    STA VT_DMACTRL              ; CFAE
    LDA #$04                    ; CFB1
    STA OAMDMA                  ; CFB3
    LDA #$3F                    ; CFB6
    STA PPUADDR                 ; CFB8
    LDA #$FF                    ; CFBB
    STA PPUADDR                 ; CFBD
    LDA PaletteBytes+255        ; CFC0
    STA PPUDATA                 ; CFC3
    RTS                         ; CFC6
FlushVramQueue:
    LDY VramQueueRead           ; CFC7
    CPY VramQueueWrite          ; CFC9
    BEQ LD012                   ; CFCB
LCFCD:
    LDA VramQueueBytes,Y        ; CFCD
    STA PPUADDR                 ; CFD0
    INY                         ; CFD3
    LDA VramQueueBytes,Y        ; CFD4
    STA PPUADDR                 ; CFD7
    INY                         ; CFDA
    LDA VramQueueBytes,Y        ; CFDB
    AND #$80                    ; CFDE
    BEQ LCFEB                   ; CFE0
    LDA PPUCTRL_Shadow          ; CFE2
    AND #$7F                    ; CFE4
    ORA #$04                    ; CFE6
    STA PPUCTRL                 ; CFE8
LCFEB:
    LDA VramQueueBytes,Y        ; CFEB
    AND #$40                    ; CFEE
    BEQ LCFFB                   ; CFF0
    LDA PPUCTRL_Shadow          ; CFF2
    AND #$7F                    ; CFF4
    AND #$FB                    ; CFF6
    STA PPUCTRL                 ; CFF8
LCFFB:
    LDA VramQueueBytes,Y        ; CFFB
    AND #$3F                    ; CFFE
    TAX                         ; D000
    INY                         ; D001
LD002:
    LDA VramQueueBytes,Y        ; D002
    STA PPUDATA                 ; D005
    INY                         ; D008
    DEX                         ; D009
    BPL LD002                   ; D00A
    CPY VramQueueWrite          ; D00C
    BNE LCFCD                   ; D00E
    STY VramQueueRead           ; D010
LD012:
    RTS                         ; D012
JumpTableA:
    ASL A                       ; D013
    TAY                         ; D014
    INY                         ; D015
    PLA                         ; D016
    STA JumpTablePtr            ; D017
    PLA                         ; D019
    STA JumpTablePtr+1          ; D01A
    LDA (JumpTablePtr),Y        ; D01C
    STA JumpTarget              ; D01E
    INY                         ; D020
    LDA (JumpTablePtr),Y        ; D021
    STA JumpTarget+1            ; D023
    JMP (JumpTarget)            ; D025
MapRom8000:
    LDA Addr8000Bank            ; D028
    STA VT_PRG_8000             ; D02A
    RTS                         ; D02D
MapRomA000:
    LDA AddrA000Bank            ; D02E
    STA VT_PRG_A000             ; D030
    RTS                         ; D033
WriteChrBanks:
    LDA ChrBankValues           ; D034
    STA VT_CHR_0000             ; D036
    LDA ChrBankValues+1         ; D039
    STA VT_CHR_0800             ; D03B
    LDA ChrBankValues+2         ; D03E
    STA VT_CHR_1000             ; D040
    LDA ChrBankValues+3         ; D043
    STA VT_CHR_1400             ; D045
    LDA ChrBankValues+4         ; D048
    STA VT_CHR_1800             ; D04A
    LDA ChrBankValues+5         ; D04D
    STA VT_CHR_1C00             ; D04F
    RTS                         ; D052
BiosKeyFun:
    LDA PadReadMode             ; D053
    AND #$80                    ; D055
    BNE LD072                   ; D057
    JSR ReadPadsTwice           ; D059
    LDA PadReadMode             ; D05C
    AND #$40                    ; D05E
    BNE LD072                   ; D060
    LDA PadHeld                 ; D062
    ORA PadHeld2                ; D064
    STA PadHeld                 ; D066
    STA PadHeld2                ; D068
    LDA PadPressed              ; D06A
    ORA PadPressed2             ; D06C
    STA PadPressed              ; D06E
    STA PadPressed2             ; D070
LD072:
    LDA PadReadMode             ; D072
    AND #$80                    ; D074
    BEQ LD089                   ; D076
    JSR ReadPadsViaIoPort       ; D078
    LDA PadReadMode             ; D07B
    AND #$40                    ; D07D
    BNE LD089                   ; D07F
    LDA PadHeld                 ; D081
    STA PadHeld2                ; D083
    LDA PadPressed              ; D085
    STA PadPressed2             ; D087
LD089:
    RTS                         ; D089
ReadPadsTwice:
    LDX #$00                    ; D08A
    JSR ReadPadsRaw             ; D08C
    LDX #$02                    ; D08F
    JSR ReadPadsRaw             ; D091
    LDA $00                     ; D094
    CMP $02                     ; D096
    BNE ClearPads               ; D098
    LDA $01                     ; D09A
    CMP $03                     ; D09C
    BNE ClearPads               ; D09E
    LDX #$00                    ; D0A0
    JSR UpdatePadEdges          ; D0A2
    INX                         ; D0A5
UpdatePadEdges:
    LDA $00,X                   ; D0A6
    STA $0F                     ; D0A8
    EOR PadHeld,X               ; D0AA
    AND $00,X                   ; D0AC
    STA PadPressed,X            ; D0AE
    LDA $0F                     ; D0B0
    STA PadHeld,X               ; D0B2
    RTS                         ; D0B4
ClearPads:
    LDA #$00                    ; D0B5
    STA PadHeld                 ; D0B7
    STA PadHeld2                ; D0B9
    STA PadPressed              ; D0BB
    STA PadPressed2             ; D0BD
    RTS                         ; D0BF
ReadPadsRaw:
    LDA #$01                    ; D0C0
    STA JOY1                    ; D0C2
    LDA #$00                    ; D0C5
    STA JOY1                    ; D0C7
    LDY #$08                    ; D0CA
LD0CC:
    LDA JOY1                    ; D0CC
    AND #$01                    ; D0CF
    STA $04                     ; D0D1
    LSR A                       ; D0D3
    ORA $04                     ; D0D4
    LSR A                       ; D0D6
    ROL $00,X                   ; D0D7
    LDA JOY2                    ; D0D9
    AND #$01                    ; D0DC
    STA $05                     ; D0DE
    LSR A                       ; D0E0
    ORA $05                     ; D0E1
    LSR A                       ; D0E3
    ROL $01,X                   ; D0E4
    DEY                         ; D0E6
    BNE LD0CC                   ; D0E7
    RTS                         ; D0E9
ReadPadsViaIoPort:
    LDX #$00                    ; D0EA
    JSR ReadPadsRaw_2           ; D0EC
    LDX #$02                    ; D0EF
    JSR ReadPadsRaw_2           ; D0F1
    LDA $00                     ; D0F4
    CMP $02                     ; D0F6
    BNE ClearPads_2             ; D0F8
    LDX #$00                    ; D0FA
    JSR UpdatePadEdges_2        ; D0FC
    LDX #$01                    ; D0FF
    LDA #$A0                    ; D101
    STA VT_IO_CTRL              ; D103
    LDA VT_IO_DATA2             ; D106
    EOR #$FF                    ; D109
    STA $0F                     ; D10B
    LDA PadHeld,X               ; D10D
    EOR $0F                     ; D10F
    AND $0F                     ; D111
    STA PadPressed,X            ; D113
    LDA $0F                     ; D115
    STA PadHeld,X               ; D117
    RTS                         ; D119
UpdatePadEdges_2:
    LDA $00,X                   ; D11A
    STA $0F                     ; D11C
    EOR PadHeld,X               ; D11E
    AND $00,X                   ; D120
    STA PadPressed,X            ; D122
    LDA $0F                     ; D124
    STA PadHeld,X               ; D126
    RTS                         ; D128
ClearPads_2:
    LDA #$00                    ; D129
    STA PadHeld                 ; D12B
    STA PadHeld2                ; D12D
    STA PadPressed              ; D12F
    STA PadPressed2             ; D131
    RTS                         ; D133
ReadPadsRaw_2:
    LDA #$01                    ; D134
    STA JOY1                    ; D136
    LDA #$00                    ; D139
    STA JOY1                    ; D13B
    LDY #$08                    ; D13E
LD140:
    LDA JOY1                    ; D140
    AND #$01                    ; D143
    STA $04                     ; D145
    LSR A                       ; D147
    ORA $04                     ; D148
    LSR A                       ; D14A
    ROL $00,X                   ; D14B
    DEY                         ; D14D
    BNE LD140                   ; D14E
    RTS                         ; D150
LD151:
    RTS                         ; D151
UploadMapRow:
    LDA MapScrollRequest        ; D152
    AND #$10                    ; D154
    BEQ LD151                   ; D156
    LDA MapScrollRequest        ; D158
    AND #$EF                    ; D15A
    STA MapScrollRequest        ; D15C
    LDA PPUCTRL_Shadow          ; D15E
    AND #$7F                    ; D160
    AND #$FB                    ; D162
    STA PPUCTRL                 ; D164
    TSX                         ; D167
    STX NmiSavedSP              ; D168
    LDX #$FF                    ; D16A
    TXS                         ; D16C
    LDA MapRowPpuAddr+1         ; D16D
    STA PPUADDR                 ; D16F
    LDA MapRowPpuAddr           ; D172
    STA PPUADDR                 ; D174
    PLA                         ; D177
    STA PPUDATA                 ; D178
    PLA                         ; D17B
    STA PPUDATA                 ; D17C
    PLA                         ; D17F
    STA PPUDATA                 ; D180
    PLA                         ; D183
    STA PPUDATA                 ; D184
    PLA                         ; D187
    STA PPUDATA                 ; D188
    PLA                         ; D18B
    STA PPUDATA                 ; D18C
    PLA                         ; D18F
    STA PPUDATA                 ; D190
    PLA                         ; D193
    STA PPUDATA                 ; D194
    PLA                         ; D197
    STA PPUDATA                 ; D198
    PLA                         ; D19B
    STA PPUDATA                 ; D19C
    PLA                         ; D19F
    STA PPUDATA                 ; D1A0
    PLA                         ; D1A3
    STA PPUDATA                 ; D1A4
    PLA                         ; D1A7
    STA PPUDATA                 ; D1A8
    PLA                         ; D1AB
    STA PPUDATA                 ; D1AC
    PLA                         ; D1AF
    STA PPUDATA                 ; D1B0
    PLA                         ; D1B3
    STA PPUDATA                 ; D1B4
    PLA                         ; D1B7
    STA PPUDATA                 ; D1B8
    PLA                         ; D1BB
    STA PPUDATA                 ; D1BC
    PLA                         ; D1BF
    STA PPUDATA                 ; D1C0
    PLA                         ; D1C3
    STA PPUDATA                 ; D1C4
    PLA                         ; D1C7
    STA PPUDATA                 ; D1C8
    PLA                         ; D1CB
    STA PPUDATA                 ; D1CC
    PLA                         ; D1CF
    STA PPUDATA                 ; D1D0
    PLA                         ; D1D3
    STA PPUDATA                 ; D1D4
    PLA                         ; D1D7
    STA PPUDATA                 ; D1D8
    PLA                         ; D1DB
    STA PPUDATA                 ; D1DC
    PLA                         ; D1DF
    STA PPUDATA                 ; D1E0
    PLA                         ; D1E3
    STA PPUDATA                 ; D1E4
    PLA                         ; D1E7
    STA PPUDATA                 ; D1E8
    PLA                         ; D1EB
    STA PPUDATA                 ; D1EC
    PLA                         ; D1EF
    STA PPUDATA                 ; D1F0
    PLA                         ; D1F3
    STA PPUDATA                 ; D1F4
    LDX #$3F                    ; D1F7
    TXS                         ; D1F9
    LDA MapAttrRowPpuAddr+1     ; D1FA
    STA PPUADDR                 ; D1FC
    LDA MapAttrRowPpuAddr       ; D1FF
    STA PPUADDR                 ; D201
    PLA                         ; D204
    STA PPUDATA                 ; D205
    PLA                         ; D208
    STA PPUDATA                 ; D209
    PLA                         ; D20C
    STA PPUDATA                 ; D20D
    PLA                         ; D210
    STA PPUDATA                 ; D211
    PLA                         ; D214
    STA PPUDATA                 ; D215
    PLA                         ; D218
    STA PPUDATA                 ; D219
    PLA                         ; D21C
    STA PPUDATA                 ; D21D
    PLA                         ; D220
    STA PPUDATA                 ; D221
    LDX NmiSavedSP              ; D224
    TXS                         ; D226
    RTS                         ; D227
LD228:
    RTS                         ; D228
UploadMapColumn:
    LDA MapScrollRequest        ; D229
    AND #$20                    ; D22B
    BEQ LD228                   ; D22D
    LDA MapScrollRequest        ; D22F
    AND #$DF                    ; D231
    STA MapScrollRequest        ; D233
    LDA PPUCTRL_Shadow          ; D235
    AND #$7F                    ; D237
    ORA #$04                    ; D239
    STA PPUCTRL                 ; D23B
    TSX                         ; D23E
    STX NmiSavedSP              ; D23F
    LDX #$1F                    ; D241
    TXS                         ; D243
    LDA MapColPpuAddr+1         ; D244
    STA PPUADDR                 ; D246
    LDA MapColPpuAddr           ; D249
    CLC                         ; D24B
    ADC #$00                    ; D24C
    STA PPUADDR                 ; D24E
    PLA                         ; D251
    STA PPUDATA                 ; D252
    PLA                         ; D255
    STA PPUDATA                 ; D256
    PLA                         ; D259
    STA PPUDATA                 ; D25A
    PLA                         ; D25D
    STA PPUDATA                 ; D25E
    PLA                         ; D261
    STA PPUDATA                 ; D262
    PLA                         ; D265
    STA PPUDATA                 ; D266
    PLA                         ; D269
    STA PPUDATA                 ; D26A
    PLA                         ; D26D
    STA PPUDATA                 ; D26E
    PLA                         ; D271
    STA PPUDATA                 ; D272
    PLA                         ; D275
    STA PPUDATA                 ; D276
    PLA                         ; D279
    STA PPUDATA                 ; D27A
    PLA                         ; D27D
    STA PPUDATA                 ; D27E
    PLA                         ; D281
    STA PPUDATA                 ; D282
    PLA                         ; D285
    STA PPUDATA                 ; D286
    PLA                         ; D289
    STA PPUDATA                 ; D28A
    PLA                         ; D28D
    STA PPUDATA                 ; D28E
    PLA                         ; D291
    STA PPUDATA                 ; D292
    PLA                         ; D295
    STA PPUDATA                 ; D296
    PLA                         ; D299
    STA PPUDATA                 ; D29A
    PLA                         ; D29D
    STA PPUDATA                 ; D29E
    PLA                         ; D2A1
    STA PPUDATA                 ; D2A2
    PLA                         ; D2A5
    STA PPUDATA                 ; D2A6
    PLA                         ; D2A9
    STA PPUDATA                 ; D2AA
    PLA                         ; D2AD
    STA PPUDATA                 ; D2AE
    PLA                         ; D2B1
    STA PPUDATA                 ; D2B2
    PLA                         ; D2B5
    STA PPUDATA                 ; D2B6
    PLA                         ; D2B9
    STA PPUDATA                 ; D2BA
    PLA                         ; D2BD
    STA PPUDATA                 ; D2BE
    PLA                         ; D2C1
    STA PPUDATA                 ; D2C2
    PLA                         ; D2C5
    STA PPUDATA                 ; D2C6
    LDX #$47                    ; D2C9
    TXS                         ; D2CB
    PLA                         ; D2CC
    STA PPUADDR                 ; D2CD
    PLA                         ; D2D0
    STA PPUADDR                 ; D2D1
    PLA                         ; D2D4
    STA PPUDATA                 ; D2D5
    PLA                         ; D2D8
    STA PPUADDR                 ; D2D9
    PLA                         ; D2DC
    STA PPUADDR                 ; D2DD
    PLA                         ; D2E0
    STA PPUDATA                 ; D2E1
    PLA                         ; D2E4
    STA PPUADDR                 ; D2E5
    PLA                         ; D2E8
    STA PPUADDR                 ; D2E9
    PLA                         ; D2EC
    STA PPUDATA                 ; D2ED
    PLA                         ; D2F0
    STA PPUADDR                 ; D2F1
    PLA                         ; D2F4
    STA PPUADDR                 ; D2F5
    PLA                         ; D2F8
    STA PPUDATA                 ; D2F9
    PLA                         ; D2FC
    STA PPUADDR                 ; D2FD
    PLA                         ; D300
    STA PPUADDR                 ; D301
    PLA                         ; D304
    STA PPUDATA                 ; D305
    PLA                         ; D308
    STA PPUADDR                 ; D309
    PLA                         ; D30C
    STA PPUADDR                 ; D30D
    PLA                         ; D310
    STA PPUDATA                 ; D311
    PLA                         ; D314
    STA PPUADDR                 ; D315
    PLA                         ; D318
    STA PPUADDR                 ; D319
    PLA                         ; D31C
    STA PPUDATA                 ; D31D
    PLA                         ; D320
    STA PPUADDR                 ; D321
    PLA                         ; D324
    STA PPUADDR                 ; D325
    PLA                         ; D328
    STA PPUDATA                 ; D329
    LDX NmiSavedSP              ; D32C
    TXS                         ; D32E
    RTS                         ; D32F
ClearPaletteBuffer:
    LDA #$0E                    ; D330
    STA $00                     ; D332
    LDA #$00                    ; D334
    STA $02                     ; D336
    LDA #$04                    ; D338
    STA $03                     ; D33A
    LDA #$80                    ; D33C
    STA $06                     ; D33E
    LDA #$00                    ; D340
    STA $07                     ; D342
    JSR FillMemory              ; D344
    RTS                         ; D347
Multiply8x8:
    LDA #$00                    ; D348
    STA $02                     ; D34A
    LDY #$08                    ; D34C
LD34E:
    LSR $00                     ; D34E
    BCC LD355                   ; D350
    CLC                         ; D352
    ADC $01                     ; D353
LD355:
    ROR A                       ; D355
    ROR $02                     ; D356
    DEY                         ; D358
    BNE LD34E                   ; D359
    STA $03                     ; D35B
    RTS                         ; D35D
Divide32by16:
    LDA #$00                    ; D35E
    STA $06                     ; D360
    STA $07                     ; D362
    LDY #$20                    ; D364
    CLC                         ; D366
    ROL $00                     ; D367
    ROL $01                     ; D369
    ROL $02                     ; D36B
    ROL $03                     ; D36D
LD36F:
    ROL $06                     ; D36F
    ROL $07                     ; D371
    BCS LD385                   ; D373
    LDA $07                     ; D375
    CMP $05                     ; D377
    BEQ LD37F                   ; D379
    BCC LD392                   ; D37B
    BCS LD385                   ; D37D
LD37F:
    LDA $06                     ; D37F
    CMP $04                     ; D381
    BCC LD392                   ; D383
LD385:
    LDA $06                     ; D385
    SBC $04                     ; D387
    STA $06                     ; D389
    LDA $07                     ; D38B
    SBC $05                     ; D38D
    STA $07                     ; D38F
    SEC                         ; D391
LD392:
    ROL $00                     ; D392
    ROL $01                     ; D394
    ROL $02                     ; D396
    ROL $03                     ; D398
    DEY                         ; D39A
    BNE LD36F                   ; D39B
    RTS                         ; D39D
RestartIrqTimer:
    LDX IRQEnable               ; D39E
    BEQ LD3AA                   ; D3A0
    LDA IrqTimerValue           ; D3A2
    STA VT_TIMER_PRELOAD        ; D3A4
    STA VT_TIMER_RELOAD         ; D3A7
LD3AA:
    LDA #$00                    ; D3AA
    STA VT_TIMER_IRQOFF,X       ; D3AC
    RTS                         ; D3AF
    PHA                         ; D3B0
    STX SprDrawX                ; D3B1
    STY SprDrawY                ; D3B3
    LDA #$00                    ; D3B5
    STA SprDrawFlip             ; D3B7
    LDA #$0C                    ; D3B9
    STA SprChrSetup             ; D3BB
    PLA                         ; D3BD
    JSR DrawSpriteByIndex       ; D3BE
    RTS                         ; D3C1
LoadStageNumber:
    STA StageNumber             ; D3C2
    LDA #$00                    ; D3C4
    STA StageStartNametable     ; D3C6
    LDA Addr8000Bank            ; D3C8
    PHA                         ; D3CA
    JSR LoadStageHoldPalette    ; D3CB
    PLA                         ; D3CE
    STA Addr8000Bank            ; D3CF
    JSR MapRom8000              ; D3D1
    RTS                         ; D3D4
; data region $07D3D5-$07D3D5 (unused): code: bank 03E $D3D5, the opcode of STA $60, first byte of the uncalled library routine $D3D5-$D3FB (see $07D3D6); its only CPU-read flag is the discarded read after the RTS at $D3D4; no JSR/JMP operand, jump table word or lo/hi immediate pair for $D3D5 in the menu's code banks
    .byte $85
; data region $07D3D6-$07D3FB (unused): code: the library routine at $D3D5 (STA $60 map number, camera from $90-$93 into $62/$63/$66/$67, JSR $E7C3 map loader with the bank saved; RTS at $D3FB), the same code as Get It Right $E50B; no JSR/JMP or pointer to $D3D5 in the module's banks (its first byte is read only as the dummy read of the RTS at $D3D4)
    .byte $60,$A5,$91,$85,$62,$A5,$90,$4A,$4A,$4A,$4A,$85,$66,$A5,$93,$85
    .byte $63,$A5,$92,$4A,$4A,$4A,$4A,$85,$67,$A5,$30,$48,$20,$C3,$E7,$68
    .byte $85,$30,$20,$28,$D0,$60
; data region $07D3FC-$07D408 (unused): code: the map-update wrapper at $D3FC (LDA $30 / PHA / JSR $ECD6 UpdateMapScroll / PLA / STA $30 / JSR MapRom8000 / RTS); no JSR/JMP or pointer to $D3FC in the module's banks
    .byte $A5,$30,$48,$20,$D6,$EC,$68,$85,$30,$20,$28,$D0,$60
EndFrameWithPalette:
    LDA NMIFlag                 ; D409
    AND #$EF                    ; D40B
    STA NMIFlag                 ; D40D
    JSR EndFrame                ; D40F
    RTS                         ; D412
ClearScreenFrame:
    LDA #$00                    ; D413
    STA IRQEnable               ; D415
    JSR JmpClrACTFun            ; D417
    JSR ClearPaletteBuffer      ; D41A
    JSR EndFrame                ; D41D
    RTS                         ; D420
; data region $07D421-$07D421 (unused): code: bank 03E $D421, the opcode of LDA $18, first byte of the uncalled routine $D421-$D427 (see $07D422: 8x16 sprites on); its only CPU-read flag is the discarded read after the RTS at $D420; no JSR/JMP operand, jump table word or lo/hi immediate pair for $D421 in the menu's code banks
    .byte $A5
; data region $07D422-$07D427 (unused): code: the rest of the routine at $D421 (LDA $18 / ORA #$20 / STA $18 / RTS: 8x16 sprites on); no JSR/JMP or pointer to $D421 in the module's banks
    .byte $18,$09,$20,$85,$18,$60
SetSprites8x8:
    LDA PPUCTRL_Shadow          ; D428
    AND #$DF                    ; D42A
    STA PPUCTRL_Shadow          ; D42C
    RTS                         ; D42E
; data region $07D42F-$07D42F (unused): code: bank 03E $D42F, the opcode of LDA #$FE, first byte of the uncalled routine $D42F-$D437 (see $07D430: stop all sounds); its only CPU-read flag is the discarded read after the RTS at $D42E; no JSR/JMP operand, jump table word or lo/hi immediate pair for $D42F in the menu's code banks
    .byte $A9
; data region $07D430-$07D437 (unused): code: the rest of LDA #$FE / STA SndRequest ($05CD) / JSR $D445 / RTS at $D42F (stop all sounds); no JSR/JMP or pointer to $D42F in the module's banks
    .byte $FE,$8D,$CD,$05,$20,$45,$D4,$60
; data region $07D438-$07D43E (unused): code: STA SndRequest / JSR $D445 / RTS at $D438 (request sound A); no JSR/JMP or pointer to $D438 in the module's banks
    .byte $8D,$CD,$05,$20,$45,$D4,$60
JmpClrACTFun:
    JMP ClrACTFun               ; D43F
JmpBiosKeyFun:
    JMP BiosKeyFun              ; D442
EndFrame:
    JSR RandomNext              ; D445
    LDA PadPressed              ; D448
    BEQ LD44F                   ; D44A
    JSR RandomNext              ; D44C
LD44F:
    LDA NMIFlag                 ; D44F
    AND #$7F                    ; D451
    STA NMIFlag                 ; D453
    JSR WaitNMI                 ; D455
    LDA NMIFlag                 ; D458
    ORA #$80                    ; D45A
    STA NMIFlag                 ; D45C
    RTS                         ; D45E
; data region $07D45F-$07D45F (unused): code: bank 03E $D45F, the opcode of LDA #$00, first byte of the uncalled library routine $D45F-$D4A4 (see $07D460); its only CPU-read flag is the discarded read after the RTS at $D45E; no JSR/JMP operand, jump table word or lo/hi immediate pair for $D45F in the menu's code banks
    .byte $A9
; data region $07D460-$07D4A4 (unused): code: the routine at $D45F (absolute value of $14/$15 into $00/$01 with its sign in $04/$05/$0F, $12/$13 into $06/$07, JSR $D4C7 with the bank saved, then $02 + $80 + $59; RTS at $D4A4), the same code as Get It Right $E595; no JSR/JMP or pointer to $D45F in the module's banks
    .byte $00,$85,$05,$85,$04,$A9,$00,$85,$0F,$A5,$15,$10,$0A,$A9,$FF,$85
    .byte $05,$85,$04,$A9,$01,$85,$0F,$A5,$14,$45,$04,$18,$65,$0F,$85,$00
    .byte $A5,$15,$45,$05,$69,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85,$06
    .byte $A5,$30,$48,$20,$C7,$D4,$68,$85,$30,$20,$28,$D0,$A5,$02,$18,$69
    .byte $80,$18,$65,$59,$60
; data region $07D4A5-$07D4C6 (unused): code: the routine at $D4A5 ($00/$01 = 0, $12/$13 into $06/$07, JSR $D527 with the bank saved, then $02 + $58; RTS at $D4C6); no JSR/JMP or pointer to $D4A5 in the module's banks
    .byte $A9,$00,$85,$00,$A9,$00,$85,$01,$A5,$13,$85,$07,$A5,$12,$85,$06
    .byte $A5,$30,$48,$20,$27,$D5,$68,$85,$30,$20,$28,$D0,$A5,$02,$18,$65
    .byte $58,$60
; data region $07D4C7-$07D526 (unused): code: ReadBankedWordTableSigned ($D4C7, to RTS at $D526), called only from $D493 in the uncalled routine at $D45F
    .byte $A5,$06,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07,$6A,$46,$07
    .byte $6A,$46,$07,$6A,$46,$07,$6A,$18,$69,$20,$85,$30,$20,$28,$D0,$46
    .byte $01,$66,$00,$46,$01,$66,$00,$46,$07,$66,$06,$46,$07,$66,$06,$46
    .byte $07,$66,$06,$A5,$06,$29,$0F,$85,$01,$06,$00,$26,$01,$A5,$01,$09
    .byte $80,$85,$01,$A0,$00,$B1,$00,$85,$02,$C8,$B1,$00,$85,$03,$A5,$02
    .byte $45,$04,$18,$65,$0F,$85,$02,$A5,$03,$45,$05,$69,$00,$85,$03,$60
; data region $07D527-$07D583 (unused): code: ReadBankedWordTable ($D527, to RTS at $D583), called only from $D4B8 in the uncalled routine at $D4A5 (other word hits only in graphics banks)
    .byte $A5,$07,$4A,$18,$69,$20,$85,$30,$20,$28,$D0,$46,$01,$66,$00,$46
    .byte $01,$66,$00,$A5,$07,$29,$01,$85,$07,$46,$07,$66,$06,$46,$07,$66
    .byte $06,$46,$07,$66,$06,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26
    .byte $07,$06,$06,$26,$07,$06,$06,$26,$07,$06,$06,$26,$07,$A5,$06,$05
    .byte $00,$85,$00,$A5,$07,$85,$01,$06,$00,$26,$01,$A5,$01,$09,$80,$85
    .byte $01,$A0,$00,$B1,$00,$85,$02,$C8,$B1,$00,$85,$03,$60
ReturnToMenu:
    LDA #$00                    ; D584
    PHA                         ; D586
    LDA #$00                    ; D587
    PHA                         ; D589
    LDA #$00                    ; D58A
    PHA                         ; D58C
    LDA #$00                    ; D58D
    PHA                         ; D58F
    LDA #$00                    ; D590
    PHA                         ; D592
    CLD                         ; D593
    SEI                         ; D594
    LDA #$00                    ; D595
    STA PPUCTRL                 ; D597
    STA PPUMASK                 ; D59A
    STA PPUSCROLL               ; D59D
    STA PPUSCROLL               ; D5A0
    STA VT_TIMER_IRQOFF         ; D5A3
    LDA #$00                    ; D5A6
    STA SND_CHN                 ; D5A8
    LDA #$C0                    ; D5AB
    STA JOY2                    ; D5AD
LD5B0:
    LDA PPUSTATUS               ; D5B0
    BMI LD5B0                   ; D5B3
LD5B5:
    LDA PPUSTATUS               ; D5B5
    BPL LD5B5                   ; D5B8
    LDA #$3F                    ; D5BA
    STA PPUADDR                 ; D5BC
    LDA #$00                    ; D5BF
    STA PPUADDR                 ; D5C1
    LDY #$00                    ; D5C4
LD5C6:
    LDA #$0E                    ; D5C6
    STA PPUDATA                 ; D5C8
    INY                         ; D5CB
    BNE LD5C6                   ; D5CC
    LDY #$00                    ; D5CE
LD5D0:
    LDA PowerResetStub,Y        ; D5D0
    STA StackPageBuffer,Y       ; D5D3
    INY                         ; D5D6
    TYA                         ; D5D7
    CLC                         ; D5D8
    ADC #$E2                    ; D5D9
    CMP #$0E                    ; D5DB
    BNE LD5D0                   ; D5DD
    JMP StackPageBuffer         ; D5DF
PowerResetStub:
    .incbin "baserom.bin", $07D5E2, $0A1E   ; never accessed in recorded play
