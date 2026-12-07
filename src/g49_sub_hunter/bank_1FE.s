; Sub Hunter -- bank $1FE, file $3FC000-$3FDFFF, CPU $C000-$DFFF
; code 1216 bytes, CPU data 304, graphics 0, untouched 6720
.segment "BANK_1FE"

    .byte $0C
LC001:
    .byte $05
LC002:
    .byte $C0,$91,$C0,$00,$02,$10,$0F,$00,$02,$00,$00,$00,$00,$11,$C0,$11
    .byte $00,$01,$00,$0E,$00,$3C,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0A
    .byte $00,$19,$00,$2B,$00,$09,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$18
    .byte $00,$03,$00,$22,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$01
    .byte $02,$20,$0F,$04,$06,$00,$00,$01,$00,$9D,$C0,$09,$00,$19,$00,$1C
    .byte $00,$1F,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$06,$00,$21,$00,$31
    .byte $00,$11,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$3C,$00,$38,$00,$27
    .byte $00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$16,$00,$18
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$20,$00,$20
    .byte $00,$20,$00,$20,$00,$20,$00,$20,$00,$20,$00,$A9,$00,$85,$7E,$A9
    .byte $00,$85,$7F,$A9,$80,$85,$87,$A5,$36,$29,$01,$F0,$04,$A9,$02,$85
    .byte $7F,$A5,$36,$29,$02,$F0,$04,$A9,$FE,$85,$7F,$A5,$36,$29,$04,$F0
    .byte $04,$A9,$02,$85,$7E,$A5,$36,$29,$08,$F0,$04,$A9,$FE,$85,$7E,$60
LC152:
    LDA #$0A                    ; C152
    STA AddrA000Bank            ; C154
    JSR MapRomA000              ; C156
    JSR $AEC7                   ; C159
    RTS                         ; C15C
LoadStage:
    LDA #$00                    ; C15D
    STA $87                     ; C15F
    LDA PPUCTRL_Shadow          ; C161
    AND #$7F                    ; C163
    STA PPUCTRL                 ; C165
    LDA PPUMASK_Shadow          ; C168
    AND #$F7                    ; C16A
    AND #$EF                    ; C16C
    STA PPUMASK                 ; C16E
    JSR ClearPaletteBuffer      ; C171
    JSR WaitVBlankStart         ; C174
    JSR UploadPalette           ; C177
    LDA Reg4106_Shadow          ; C17A
    STA VT_4106                 ; C17C
    LDA $52                     ; C17F
    ASL A                       ; C181
    TAY                         ; C182
    LDA LC001,Y                 ; C183
    STA $04                     ; C186
    LDA LC002,Y                 ; C188
    STA $05                     ; C18B
    BCC LC199                   ; C18D
    .byte $B9,$01,$C1,$85,$04,$B9,$02,$C1,$85,$05
LC199:
    LDY #$00                    ; C199
    LDA ($04),Y                 ; C19B
    STA $4A                     ; C19D
    INY                         ; C19F
    LDA ($04),Y                 ; C1A0
    STA $4B                     ; C1A2
    INY                         ; C1A4
    LDA ($04),Y                 ; C1A5
    STA $57                     ; C1A7
    INY                         ; C1A9
    LDA ($04),Y                 ; C1AA
    STA $56                     ; C1AC
    INY                         ; C1AE
    LDA ($04),Y                 ; C1AF
    STA $4C                     ; C1B1
    INY                         ; C1B3
    LDA ($04),Y                 ; C1B4
    STA $4D                     ; C1B6
    INY                         ; C1B8
    LDA ($04),Y                 ; C1B9
    STA $53                     ; C1BB
    INY                         ; C1BD
    LDA ($04),Y                 ; C1BE
    STA $54                     ; C1C0
    INY                         ; C1C2
    LDA ($04),Y                 ; C1C3
    STA $4E                     ; C1C5
    INY                         ; C1C7
    LDA ($04),Y                 ; C1C8
    STA $4F                     ; C1CA
    INY                         ; C1CC
    LDA ($04),Y                 ; C1CD
    STA $50                     ; C1CF
    INY                         ; C1D1
    LDA ($04),Y                 ; C1D2
    STA $51                     ; C1D4
    LDA Reg2010_Shadow          ; C1D6
    AND #$6D                    ; C1D8
    ORA #$04                    ; C1DA
    ORA $4B                     ; C1DC
    STA Reg2010_Shadow          ; C1DE
    STA VT_GFXCTRL1             ; C1E0
    LDA Reg2010_Shadow          ; C1E3
    AND #$10                    ; C1E5
    BEQ LC1FF                   ; C1E7
    .byte $A5,$48,$18,$69,$00,$0A,$18,$65,$4C,$85,$4C,$A5,$48,$18,$69,$00
    .byte $0A,$18,$65,$4D,$85,$4D
LC1FF:
    LDA Reg2010_Shadow          ; C1FF
    AND #$10                    ; C201
    BNE LC221                   ; C203
    LDA LaunchChrBase           ; C205
    CLC                         ; C207
    ADC #$00                    ; C208
    ASL A                       ; C20A
    ASL A                       ; C20B
    ASL A                       ; C20C
    ASL A                       ; C20D
    CLC                         ; C20E
    ADC $4C                     ; C20F
    STA $4C                     ; C211
    LDA LaunchChrBase           ; C213
    CLC                         ; C215
    ADC #$00                    ; C216
    ASL A                       ; C218
    ASL A                       ; C219
    ASL A                       ; C21A
    ASL A                       ; C21B
    CLC                         ; C21C
    ADC $4D                     ; C21D
    STA $4D                     ; C21F
LC221:
    LDA $4C                     ; C221
    STA ChrBank0000             ; C223
    LDA $4D                     ; C225
    STA ChrBank0800             ; C227
    JSR WriteChrBanks           ; C229
    LDA Reg2018_Shadow          ; C22C
    AND #$F7                    ; C22E
    ORA $53                     ; C230
    STA Reg2018_Shadow          ; C232
    STA VT_CHR_VA18             ; C234
    JSR DrawStageNametables     ; C237
    LDA $50                     ; C23A
    STA $04                     ; C23C
    LDA $51                     ; C23E
    STA $05                     ; C240
    LDY #$00                    ; C242
    LDX #$00                    ; C244
LC246:
    LDA ($04),Y                 ; C246
    STA PaletteBuffer,X         ; C248
    INY                         ; C24B
    LDA ($04),Y                 ; C24C
    STA $0480,X                 ; C24E
    INY                         ; C251
    INX                         ; C252
    CPX #$10                    ; C253
    BNE LC246                   ; C255
    LDX #$00                    ; C257
LC259:
    LDA ($04),Y                 ; C259
    STA $0420,X                 ; C25B
    INY                         ; C25E
    LDA ($04),Y                 ; C25F
    STA $04A0,X                 ; C261
    INY                         ; C264
    INX                         ; C265
    CPX #$10                    ; C266
    BNE LC259                   ; C268
    LDX #$00                    ; C26A
LC26C:
    LDA ($04),Y                 ; C26C
    STA $0440,X                 ; C26E
    INY                         ; C271
    LDA ($04),Y                 ; C272
    STA $04C0,X                 ; C274
    INY                         ; C277
    INX                         ; C278
    CPX #$10                    ; C279
    BNE LC26C                   ; C27B
    LDX #$00                    ; C27D
LC27F:
    LDA ($04),Y                 ; C27F
    STA $0460,X                 ; C281
    INY                         ; C284
    LDA ($04),Y                 ; C285
    STA $04E0,X                 ; C287
    INY                         ; C28A
    INX                         ; C28B
    CPX #$10                    ; C28C
    BNE LC27F                   ; C28E
    LDA PaletteBuffer           ; C290
    STA $0408                   ; C293
    STA $0410                   ; C296
    STA $0418                   ; C299
    LDA $55                     ; C29C
    AND #$03                    ; C29E
    STA $0F                     ; C2A0
    LDA PPUCTRL_Shadow          ; C2A2
    AND #$FC                    ; C2A4
    ORA $0F                     ; C2A6
    STA PPUCTRL_Shadow          ; C2A8
    LDA $58                     ; C2AA
    AND #$0F                    ; C2AC
    ASL A                       ; C2AE
    ASL A                       ; C2AF
    ASL A                       ; C2B0
    ASL A                       ; C2B1
    STA ScrollY                 ; C2B2
    LDA $59                     ; C2B4
    AND #$0F                    ; C2B6
    ASL A                       ; C2B8
    ASL A                       ; C2B9
    ASL A                       ; C2BA
    ASL A                       ; C2BB
    STA ScrollX                 ; C2BC
    LDA $58                     ; C2BE
    AND #$10                    ; C2C0
    LSR A                       ; C2C2
    LSR A                       ; C2C3
    LSR A                       ; C2C4
    STA $0F                     ; C2C5
    LDA $59                     ; C2C7
    AND #$10                    ; C2C9
    LSR A                       ; C2CB
    LSR A                       ; C2CC
    LSR A                       ; C2CD
    LSR A                       ; C2CE
    ORA $0F                     ; C2CF
    CLC                         ; C2D1
    ADC #$00                    ; C2D2
    AND #$03                    ; C2D4
    STA $0F                     ; C2D6
    LDA PPUCTRL_Shadow          ; C2D8
    AND #$FC                    ; C2DA
    ORA $0F                     ; C2DC
    STA PPUCTRL_Shadow          ; C2DE
    JSR WaitVBlankStart         ; C2E0
    JSR UploadPalette           ; C2E3
    LDA ScrollX                 ; C2E6
    STA PPUSCROLL               ; C2E8
    LDA ScrollY                 ; C2EB
    STA PPUSCROLL               ; C2ED
    LDA Reg2010_Shadow          ; C2F0
    STA VT_GFXCTRL1             ; C2F2
    LDA PPUCTRL_Shadow          ; C2F5
    STA PPUCTRL                 ; C2F7
    LDA PPUMASK_Shadow          ; C2FA
    STA PPUMASK                 ; C2FC
    RTS                         ; C2FF
DrawStageNametables:
    LDA $4A                     ; C300
    AND #$03                    ; C302
    JSR JumpTableA              ; C304
    .word DrawNametablesLayout0 ; C307
    .word DrawNametablesLayout1 ; C309
    .word DrawNametablesLayout2 ; C30B
    .word DrawNametablesLayout3 ; C30D
DrawNametablesLayout0:
    LDA #$00                    ; C30F
    STA $17                     ; C311
    LDA #$00                    ; C313
    STA $00                     ; C315
    LDA #$20                    ; C317
    STA $01                     ; C319
    JSR DrawNametable           ; C31B
    RTS                         ; C31E
DrawNametablesLayout1:
    LDA #$00                    ; C31F
    STA $17                     ; C321
    LDA #$00                    ; C323
    STA $00                     ; C325
    LDA #$20                    ; C327
    STA $01                     ; C329
    JSR DrawNametable           ; C32B
    LDA #$01                    ; C32E
    STA $17                     ; C330
    LDA #$00                    ; C332
    STA $00                     ; C334
    LDA #$2C                    ; C336
    STA $01                     ; C338
    JSR DrawNametable           ; C33A
    RTS                         ; C33D
DrawNametablesLayout2:
    LDA #$00                    ; C33E
    STA $17                     ; C340
    LDA #$00                    ; C342
    STA $00                     ; C344
    LDA #$20                    ; C346
    STA $01                     ; C348
    JSR DrawNametable           ; C34A
    LDA #$01                    ; C34D
    STA $17                     ; C34F
    LDA #$00                    ; C351
    STA $00                     ; C353
    LDA #$2C                    ; C355
    STA $01                     ; C357
    JSR DrawNametable           ; C359
    RTS                         ; C35C
DrawNametablesLayout3:
    LDA #$00                    ; C35D
    STA $17                     ; C35F
    LDA #$00                    ; C361
    STA $00                     ; C363
    LDA #$20                    ; C365
    STA $01                     ; C367
    JSR DrawNametable           ; C369
    RTS                         ; C36C
DrawNametable:
    LDA $4E                     ; C36D
    CLC                         ; C36F
    ADC $17                     ; C370
    STA $06                     ; C372
    LDA $4F                     ; C374
    ADC #$00                    ; C376
    STA $07                     ; C378
    LSR $06                     ; C37A
    ROR $07                     ; C37C
    LSR $06                     ; C37E
    ROR $07                     ; C380
    LSR $06                     ; C382
    ROR $07                     ; C384
    LDA #$04                    ; C386
    CLC                         ; C388
    ADC $06                     ; C389
    STA $02                     ; C38B
    LDA #$00                    ; C38D
    CLC                         ; C38F
    ADC $07                     ; C390
    STA $03                     ; C392
    LDA $02                     ; C394
    ASL A                       ; C396
    STA Addr8000Bank            ; C397
    JSR MapRom8000              ; C399
    LDA $4E                     ; C39C
    CLC                         ; C39E
    ADC $17                     ; C39F
    AND #$07                    ; C3A1
    STA $07                     ; C3A3
    LDA $4F                     ; C3A5
    ADC #$00                    ; C3A7
    STA $06                     ; C3A9
    ASL $07                     ; C3AB
    ASL $07                     ; C3AD
    LDA $07                     ; C3AF
    CLC                         ; C3B1
    ADC #$80                    ; C3B2
    STA $05                     ; C3B4
    LDA $06                     ; C3B6
    STA $04                     ; C3B8
    LDA $01                     ; C3BA
    STA PPUADDR                 ; C3BC
    LDA $00                     ; C3BF
    STA PPUADDR                 ; C3C1
    LDA #$00                    ; C3C4
    STA $06                     ; C3C6
    LDA #$04                    ; C3C8
    STA $07                     ; C3CA
    LDY #$00                    ; C3CC
LC3CE:
    LDA ($04),Y                 ; C3CE
    STA PPUDATA                 ; C3D0
    LDA $04                     ; C3D3
    CLC                         ; C3D5
    ADC #$01                    ; C3D6
    STA $04                     ; C3D8
    LDA $05                     ; C3DA
    ADC #$00                    ; C3DC
    STA $05                     ; C3DE
    LDA $06                     ; C3E0
    SEC                         ; C3E2
    SBC #$01                    ; C3E3
    STA $06                     ; C3E5
    LDA $07                     ; C3E7
    SBC #$00                    ; C3E9
    STA $07                     ; C3EB
    LDA $06                     ; C3ED
    ORA $07                     ; C3EF
    BNE LC3CE                   ; C3F1
    LDA $04                     ; C3F3
    SEC                         ; C3F5
    SBC #$40                    ; C3F6
    STA $04                     ; C3F8
    LDA $05                     ; C3FA
    SBC #$00                    ; C3FC
    STA $05                     ; C3FE
    LDA $01                     ; C400
    AND #$04                    ; C402
    STA $00                     ; C404
    LDA $01                     ; C406
    AND #$08                    ; C408
    LSR A                       ; C40A
    ORA $00                     ; C40B
    ASL A                       ; C40D
    ASL A                       ; C40E
    ASL A                       ; C40F
    ASL A                       ; C410
    TAX                         ; C411
    LDY #$00                    ; C412
LC414:
    LDA ($04),Y                 ; C414
    STA $0140,X                 ; C416
    INX                         ; C419
    INY                         ; C41A
    CPY #$40                    ; C41B
    BNE LC414                   ; C41D
    RTS                         ; C41F
QueueScreenBlockX2:
    TYA                         ; C420
    PHA                         ; C421
    TXA                         ; C422
    PHA                         ; C423
    LSR $05                     ; C424
    ROR $04                     ; C426
    LSR $03                     ; C428
    ROR $02                     ; C42A
    LDA $05                     ; C42C
    LSR A                       ; C42E
    LSR A                       ; C42F
    CLC                         ; C430
    ADC $4E                     ; C431
    LSR A                       ; C433
    LSR A                       ; C434
    LSR A                       ; C435
    CLC                         ; C436
    ADC #$04                    ; C437
    ASL A                       ; C439
    STA Addr8000Bank            ; C43A
    JSR MapRom8000              ; C43C
    LDA $05                     ; C43F
    AND #$03                    ; C441
    STA $01                     ; C443
    LDA $05                     ; C445
    LSR A                       ; C447
    LSR A                       ; C448
    CLC                         ; C449
    ADC $4E                     ; C44A
    AND #$07                    ; C44C
    ASL A                       ; C44E
    ASL A                       ; C44F
    CLC                         ; C450
    ADC $01                     ; C451
    CLC                         ; C453
    ADC #$80                    ; C454
    STA $05                     ; C456
    LDA $03                     ; C458
    CLC                         ; C45A
    AND #$0F                    ; C45B
    ADC #$20                    ; C45D
    STA $03                     ; C45F
    LDX #$00                    ; C461
LC463:
    LDY #$00                    ; C463
    TXA                         ; C465
    PHA                         ; C466
    LDX VramQueueWrite          ; C467
    LDA $03                     ; C469
    STA VramQueue,X             ; C46B
    INX                         ; C46E
    LDA $02                     ; C46F
    STA VramQueue,X             ; C471
    INX                         ; C474
    LDA $06                     ; C475
    SEC                         ; C477
    SBC #$01                    ; C478
    ORA #$40                    ; C47A
    STA VramQueue,X             ; C47C
    INX                         ; C47F
LC480:
    LDA ($04),Y                 ; C480
    STA VramQueue,X             ; C482
    INX                         ; C485
    INY                         ; C486
    CPY $06                     ; C487
    BNE LC480                   ; C489
    STX VramQueueWrite          ; C48B
    PLA                         ; C48D
    TAX                         ; C48E
    LDA $04                     ; C48F
    CLC                         ; C491
    ADC #$20                    ; C492
    STA $04                     ; C494
    LDA $05                     ; C496
    ADC #$00                    ; C498
    STA $05                     ; C49A
    LDA $02                     ; C49C
    CLC                         ; C49E
    ADC #$20                    ; C49F
    STA $02                     ; C4A1
    LDA $03                     ; C4A3
    ADC #$00                    ; C4A5
    STA $03                     ; C4A7
    INX                         ; C4A9
    CPX $07                     ; C4AA
    BNE LC463                   ; C4AC
    PLA                         ; C4AE
    TAX                         ; C4AF
    PLA                         ; C4B0
    TAY                         ; C4B1
    RTS                         ; C4B2
    .byte $98,$48,$8A,$48,$46,$05,$66,$04,$46,$03,$66,$02,$A5,$05,$4A,$4A
    .byte $18,$65,$4E,$4A,$4A,$4A,$18,$69,$04,$0A,$85,$30,$20,$8A,$E1,$A2
    .byte $00,$A0,$00,$98,$48,$85,$17,$18,$65,$04,$85,$00,$A5,$05,$69,$00
    .byte $29,$03,$85,$01,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00
    .byte $46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00
    .byte $06,$00,$06,$00,$06,$00,$A5,$04,$18,$65,$17,$29,$1F,$4A,$4A,$18
    .byte $65,$00,$18,$69,$C0,$85,$00,$A9,$03,$85,$01,$A5,$05,$4A,$4A,$18
    .byte $65,$4E,$29,$07,$0A,$0A,$18,$65,$01,$18,$69,$80,$85,$01,$A0,$00
    .byte $B1,$00,$85,$0E,$A5,$04,$18,$65,$17,$29,$40,$4A,$4A,$4A,$4A,$4A
    .byte $85,$0F,$A5,$04,$18,$65,$17,$29,$02,$4A,$18,$65,$0F,$A8,$A5,$0E
    .byte $39,$45,$C6,$C0,$00,$F0,$06,$4A,$4A,$88,$4C,$56,$C5,$85,$0F,$68
    .byte $A8,$18,$65,$02,$85,$00,$A5,$03,$69,$00,$29,$03,$85,$01,$8A,$48
    .byte $98,$48,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01
    .byte $66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$46,$01,$66,$00,$06,$00
    .byte $06,$00,$06,$00,$A5,$02,$18,$65,$17,$29,$1F,$4A,$4A,$18,$65,$00
    .byte $85,$00,$A5,$03,$29,$04,$0A,$0A,$0A,$0A,$18,$65,$00,$AA,$A5,$03
    .byte $29,$FC,$18,$69,$03,$18,$69,$20,$85,$01,$A5,$00,$18,$69,$C0,$85
    .byte $00,$A5,$02,$18,$65,$17,$29,$40,$4A,$4A,$4A,$4A,$4A,$85,$0E,$A5
    .byte $02,$18,$65,$17,$29,$02,$4A,$18,$65,$0E,$0A,$0A,$18,$65,$0F,$A8
    .byte $BD,$40,$01,$39,$59,$C6,$19,$49,$C6,$9D,$40,$01,$BD,$40,$01,$85
    .byte $0E,$A6,$2D,$A5,$01,$9D,$00,$03,$E8,$A5,$00,$9D,$00,$03,$E8,$A9
    .byte $40,$9D,$00,$03,$E8,$A5,$0E,$9D,$00,$03,$E8,$86,$2D,$68,$A8,$68
    .byte $AA,$C8,$C8,$C4,$06,$F0,$03,$4C,$D6,$C4,$A5,$04,$18,$69,$40,$85
    .byte $04,$A5,$05,$69,$00,$85,$05,$A5,$02,$18,$69,$40,$85,$02,$A5,$03
    .byte $69,$00,$85,$03,$E8,$E8,$E4,$07,$F0,$03,$4C,$D4,$C4,$68,$AA,$68
    .byte $A8,$60,$03,$0C,$30,$C0,$00,$01,$02,$03,$00,$04,$08,$0C,$00,$10
    .byte $20,$30,$00,$40,$80,$C0,$FC,$FC,$FC,$FC,$F3,$F3,$F3,$F3,$CF,$CF
    .byte $CF,$CF,$3F,$3F,$3F,$3F
HitCenterOfX:
    JSR HitCenterYOfX           ; C669
    JSR HitCenterXOfX           ; C66C
    RTS                         ; C66F
HitCenterYOfX:
    LDA $0A80,X                 ; C670
    CLC                         ; C673
    ADC $0A60,X                 ; C674
    LSR A                       ; C677
    STA $0E                     ; C678
    LDA EVTYPosiL,X             ; C67A
    SEC                         ; C67D
    SBC $0A60,X                 ; C67E
    STA $12                     ; C681
    LDA $0850,X                 ; C683
    SBC #$00                    ; C686
    STA $13                     ; C688
    LDA $12                     ; C68A
    CLC                         ; C68C
    ADC $0E                     ; C68D
    STA $12                     ; C68F
    LDA $13                     ; C691
    ADC #$00                    ; C693
    STA $13                     ; C695
    RTS                         ; C697
HitCenterXOfX:
    LDA $0A90,X                 ; C698
    CLC                         ; C69B
    ADC $0A70,X                 ; C69C
    LSR A                       ; C69F
    STA $10                     ; C6A0
    LDA EVTXPosiL,X             ; C6A2
    SEC                         ; C6A5
    SBC $0A70,X                 ; C6A6
    STA $14                     ; C6A9
    LDA $0880,X                 ; C6AB
    SBC #$00                    ; C6AE
    STA $15                     ; C6B0
    LDA $14                     ; C6B2
    CLC                         ; C6B4
    ADC $10                     ; C6B5
    STA $14                     ; C6B7
    LDA $15                     ; C6B9
    ADC #$00                    ; C6BB
    STA $15                     ; C6BD
    RTS                         ; C6BF
HitCenterOfY:
    JSR HitCenterYOfY           ; C6C0
    JSR HitCenterXOfY           ; C6C3
    RTS                         ; C6C6
HitCenterYOfY:
    LDA $0A80,Y                 ; C6C7
    CLC                         ; C6CA
    ADC $0A60,Y                 ; C6CB
    LSR A                       ; C6CE
    STA $00                     ; C6CF
    LDA EVTYPosiL,Y             ; C6D1
    SEC                         ; C6D4
    SBC $0A60,Y                 ; C6D5
    STA $06                     ; C6D8
    LDA $0850,Y                 ; C6DA
    SBC #$00                    ; C6DD
    STA $07                     ; C6DF
    LDA $06                     ; C6E1
    CLC                         ; C6E3
    ADC $00                     ; C6E4
    STA $06                     ; C6E6
    LDA $07                     ; C6E8
    ADC #$00                    ; C6EA
    STA $07                     ; C6EC
    RTS                         ; C6EE
HitCenterXOfY:
    LDA $0A90,Y                 ; C6EF
    CLC                         ; C6F2
    ADC $0A70,Y                 ; C6F3
    LSR A                       ; C6F6
    STA $04                     ; C6F7
    LDA EVTXPosiL,Y             ; C6F9
    SEC                         ; C6FC
    SBC $0A70,Y                 ; C6FD
    STA $02                     ; C700
    LDA $0880,Y                 ; C702
    SBC #$00                    ; C705
    STA $03                     ; C707
    LDA $02                     ; C709
    CLC                         ; C70B
    ADC $04                     ; C70C
    STA $02                     ; C70E
    LDA $03                     ; C710
    ADC #$00                    ; C712
    STA $03                     ; C714
    RTS                         ; C716
TestHitOverlap:
    LDA $0E                     ; C717
    CLC                         ; C719
    ADC $00                     ; C71A
    STA $00                     ; C71C
    LDA $10                     ; C71E
    CLC                         ; C720
    ADC $04                     ; C721
    STA $04                     ; C723
    LDA $12                     ; C725
    SEC                         ; C727
    SBC $06                     ; C728
    STA $06                     ; C72A
    LDA $13                     ; C72C
    SBC $07                     ; C72E
    STA $07                     ; C730
    BPL LC745                   ; C732
    .byte $A5,$06,$49,$FF,$18,$69,$01,$85,$06,$A5,$07,$49,$FF,$69,$00,$85
    .byte $07
LC745:
    LDA $14                     ; C745
    SEC                         ; C747
    SBC $02                     ; C748
    STA $02                     ; C74A
    LDA $15                     ; C74C
    SBC $03                     ; C74E
    STA $03                     ; C750
    BPL LC765                   ; C752
    LDA $02                     ; C754
    EOR #$FF                    ; C756
    CLC                         ; C758
    ADC #$01                    ; C759
    STA $02                     ; C75B
    LDA $03                     ; C75D
    EOR #$FF                    ; C75F
    ADC #$00                    ; C761
    STA $03                     ; C763
LC765:
    LDA $07                     ; C765
    BNE LC778                   ; C767
    LDA $03                     ; C769
    BNE LC778                   ; C76B
    LDA $00                     ; C76D
    CMP $06                     ; C76F
    BCC LC779                   ; C771
    .byte $A5,$04,$C5,$02,$60
LC778:
    CLC                         ; C778
LC779:
    RTS                         ; C779
    .byte $8A,$09,$40,$99,$E0,$09,$98,$09,$40,$9D,$E0,$09,$BD,$B0,$09,$C9
    .byte $FF,$F0,$0B,$38,$F9,$C0,$09,$B0,$02,$A9,$00,$9D,$B0,$09,$B9,$B0
    .byte $09,$C9,$FF,$F0,$0B,$38,$FD,$C0,$09,$B0,$02,$A9,$00,$99,$B0,$09
    .byte $60,$A2,$00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$69,$C6,$A0,$0F,$98
    .byte $45,$26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$C0,$C6
    .byte $20,$17,$C7,$90,$03,$20,$7A,$C7,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$02
    .byte $D0,$D1,$60
LC7DD:
    LDX #$00                    ; C7DD
LC7DF:
    LDA $09D0,X                 ; C7DF
    AND #$0F                    ; C7E2
    BEQ LC809                   ; C7E4
    JSR HitCenterOfX            ; C7E6
    LDY #$02                    ; C7E9
LC7EB:
    TYA                         ; C7EB
    EOR FrameCounter            ; C7EC
    AND #$01                    ; C7EE
    BNE LC804                   ; C7F0
    LDA $09D0,Y                 ; C7F2
    AND #$0F                    ; C7F5
    BEQ LC804                   ; C7F7
    JSR HitCenterOfY            ; C7F9
    JSR TestHitOverlap          ; C7FC
    BCC LC804                   ; C7FF
    .byte $20,$7A,$C7
LC804:
    INY                         ; C804
    CPY #$09                    ; C805
    BNE LC7EB                   ; C807
LC809:
    INX                         ; C809
    CPX #$02                    ; C80A
    BNE LC7DF                   ; C80C
    RTS                         ; C80E
LC80F:
    LDX #$00                    ; C80F
LC811:
    LDA $09D0,X                 ; C811
    AND #$0F                    ; C814
    BEQ LC83B                   ; C816
    JSR HitCenterOfX            ; C818
    LDY #$09                    ; C81B
LC81D:
    TYA                         ; C81D
    EOR FrameCounter            ; C81E
    AND #$01                    ; C820
    BNE LC836                   ; C822
    LDA $09D0,Y                 ; C824
    AND #$0F                    ; C827
    BEQ LC836                   ; C829
    .byte $20,$C0,$C6,$20,$17,$C7,$90,$03,$20,$7A,$C7
LC836:
    INY                         ; C836
    CPY #$0E                    ; C837
    BNE LC81D                   ; C839
LC83B:
    INX                         ; C83B
    CPX #$02                    ; C83C
    BNE LC811                   ; C83E
    RTS                         ; C840
    .byte $A2,$02,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$69,$C6,$A0,$0E,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$C0,$C6,$20
    .byte $17,$C7,$90,$03,$20,$7A,$C7,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$09,$D0
    .byte $D1,$60
LC873:
    LDX #$02                    ; C873
LC875:
    LDA $09D0,X                 ; C875
    AND #$0F                    ; C878
    BEQ LC89F                   ; C87A
    JSR HitCenterOfX            ; C87C
    LDY #$09                    ; C87F
LC881:
    TYA                         ; C881
    EOR FrameCounter            ; C882
    AND #$01                    ; C884
    BNE LC89A                   ; C886
    LDA $09D0,Y                 ; C888
    AND #$0F                    ; C88B
    BEQ LC89A                   ; C88D
    .byte $20,$C0,$C6,$20,$17,$C7,$90,$03,$20,$7A,$C7
LC89A:
    INY                         ; C89A
    CPY #$0E                    ; C89B
    BNE LC881                   ; C89D
LC89F:
    INX                         ; C89F
    CPX #$09                    ; C8A0
    BNE LC875                   ; C8A2
    RTS                         ; C8A4
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$2E,$A9,$FF,$9D,$E0,$0B,$20,$69
    .byte $C6,$A0,$0F,$B9,$D0,$09,$29,$0F,$F0,$18,$A9,$FF,$99,$E0,$0B,$20
    .byte $C0,$C6,$20,$17,$C7,$90,$0B,$20,$7A,$C7,$98,$9D,$E0,$0B,$8A,$99
    .byte $E0,$0B,$C8,$C0,$10,$D0,$DC,$E8,$E0,$02,$D0,$C6,$60
LC8E2:
    LDX #$00                    ; C8E2
LC8E4:
    LDA $09E0,X                 ; C8E4
    AND #$40                    ; C8E7
    BEQ LC8F3                   ; C8E9
    .byte $BD,$E0,$09,$29,$BF,$9D,$E0,$09
LC8F3:
    INX                         ; C8F3
    CPX #$10                    ; C8F4
    BNE LC8E4                   ; C8F6
    RTS                         ; C8F8
    .incbin "baserom.bin", $3FC8F9, $1707   ; 0% read by CPU
