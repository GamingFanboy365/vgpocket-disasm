; Lawn Gems -- bank $1EE, file $3DC000-$3DDFFF, CPU $C000-$DFFF
; code 2732 bytes, CPU data 701, graphics 0, untouched 5205
.segment "BANK_1EE"

    .byte $0C
LC001:
    .byte $05
LC002:
    .byte $C0,$91,$C0,$01,$02,$20,$0F,$00,$02,$00,$00,$00,$00,$11,$C0,$0E
    .byte $00,$21,$00,$08,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$18
    .byte $00,$39,$00,$09,$00,$07,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$19
    .byte $00,$0B,$00,$00,$00,$3D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$16
    .byte $00,$29,$00,$2A,$00,$20,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$01
    .byte $02,$20,$0F,$04,$06,$00,$00,$02,$00,$9D,$C0,$0E,$00,$07,$00,$08
    .byte $00,$09,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$20,$00,$27,$00,$19
    .byte $00,$28,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$3D,$00,$16,$00,$29
    .byte $00,$39,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$18,$00,$00,$00,$21
    .byte $00,$1D,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$A9,$00,$85,$7E,$A9
    .byte $00,$85,$7F,$A9,$80,$85,$87,$A5,$36,$29,$01,$F0,$04,$A9,$02,$85
    .byte $7F,$A5,$36,$29,$02,$F0,$04,$A9,$FE,$85,$7F,$A5,$36,$29,$04,$F0
    .byte $04,$A9,$02,$85,$7E,$A5,$36,$29,$08,$F0,$04,$A9,$FE,$85,$7E,$60
LC152:
    LDA #$0A                    ; C152
    STA AddrA000Bank            ; C154
    JSR MapRomA000              ; C156
    JSR $ABE2                   ; C159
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
    LDA $06                     ; C734
    EOR #$FF                    ; C736
    CLC                         ; C738
    ADC #$01                    ; C739
    STA $06                     ; C73B
    LDA $07                     ; C73D
    EOR #$FF                    ; C73F
    ADC #$00                    ; C741
    STA $07                     ; C743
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
    LDA $04                     ; C773
    CMP $02                     ; C775
    RTS                         ; C777
LC778:
    CLC                         ; C778
LC779:
    RTS                         ; C779
RecordHit:
    TXA                         ; C77A
    ORA #$40                    ; C77B
    STA $09E0,Y                 ; C77D
    TYA                         ; C780
    ORA #$40                    ; C781
    STA $09E0,X                 ; C783
    LDA $09B0,X                 ; C786
    CMP #$FF                    ; C789
    BEQ LC798                   ; C78B
    .byte $38,$F9,$C0,$09,$B0,$02,$A9,$00,$9D,$B0,$09
LC798:
    LDA $09B0,Y                 ; C798
    CMP #$FF                    ; C79B
    BEQ LC7AA                   ; C79D
    .byte $38,$FD,$C0,$09,$B0,$02,$A9,$00,$99,$B0,$09
LC7AA:
    RTS                         ; C7AA
    .byte $A2,$00,$BD,$D0,$09,$29,$0F,$F0,$23,$20,$69,$C6,$A0,$0F,$98,$45
    .byte $26,$29,$01,$D0,$12,$B9,$D0,$09,$29,$0F,$F0,$0B,$20,$C0,$C6,$20
    .byte $17,$C7,$90,$03,$20,$7A,$C7,$C8,$C0,$0F,$D0,$E2,$E8,$E0,$02,$D0
    .byte $D1,$60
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
    JSR RecordHit               ; C801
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
    JSR HitCenterOfY            ; C82B
    JSR TestHitOverlap          ; C82E
    BCC LC836                   ; C831
    .byte $20,$7A,$C7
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
    JSR HitCenterOfY            ; C88F
    JSR TestHitOverlap          ; C892
    BCC LC89A                   ; C895
    .byte $20,$7A,$C7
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
ClearHitFlags:
    LDX #$00                    ; C8E2
LC8E4:
    LDA $09E0,X                 ; C8E4
    AND #$40                    ; C8E7
    BEQ LC8F3                   ; C8E9
    LDA $09E0,X                 ; C8EB
    AND #$BF                    ; C8EE
    STA $09E0,X                 ; C8F0
LC8F3:
    INX                         ; C8F3
    CPX #$10                    ; C8F4
    BNE LC8E4                   ; C8F6
    RTS                         ; C8F8
StateMajor4:
    INC $05E5                   ; C8F9
    LDA $05E5                   ; C8FC
    AND #$07                    ; C8FF
    JSR JumpTableA              ; C901
    .word LC910                 ; C904
    .word LC95E                 ; C906
    .word LC9AC                 ; C908
    .word LC9FA                 ; C90A
    .word LCA48                 ; C90C
    .word LCA96                 ; C90E
LC910:
    LDA #$0A                    ; C910
    STA $05D4                   ; C912
    LDA #$03                    ; C915
    STA $05D5                   ; C917
    LDA #$0B                    ; C91A
    STA $05D1                   ; C91C
    LDA #$05                    ; C91F
    STA $05D2                   ; C921
    LDA #$02                    ; C924
    STA $05D3                   ; C926
    LDA #$98                    ; C929
    STA $0C06                   ; C92B
    LDA #$18                    ; C92E
    STA $0C08                   ; C930
    LDA #$00                    ; C933
    STA $0C09                   ; C935
    STA $0C07                   ; C938
    LDA #$00                    ; C93B
    STA $0C02                   ; C93D
    JSR $B1FD                   ; C940
    LDA #$D8                    ; C943
    STA $0C06                   ; C945
    LDA #$D4                    ; C948
    STA $0C08                   ; C94A
    LDA #$00                    ; C94D
    STA $0C09                   ; C94F
    STA $0C07                   ; C952
    JSR $B83D                   ; C955
    LDA #$20                    ; C958
    JSR SetStateMajor           ; C95A
    RTS                         ; C95D
LC95E:
    LDA #$01                    ; C95E
    STA $05D4                   ; C960
    LDA #$03                    ; C963
    STA $05D5                   ; C965
    LDA #$0B                    ; C968
    STA $05D1                   ; C96A
    LDA #$03                    ; C96D
    STA $05D2                   ; C96F
    LDA #$02                    ; C972
    STA $05D3                   ; C974
    LDA #$28                    ; C977
    STA $0C06                   ; C979
    LDA #$18                    ; C97C
    STA $0C08                   ; C97E
    LDA #$00                    ; C981
    STA $0C09                   ; C983
    STA $0C07                   ; C986
    LDA #$00                    ; C989
    STA $0C02                   ; C98B
    JSR $B1FD                   ; C98E
    LDA #$D8                    ; C991
    STA $0C06                   ; C993
    LDA #$D4                    ; C996
    STA $0C08                   ; C998
    LDA #$00                    ; C99B
    STA $0C09                   ; C99D
    STA $0C07                   ; C9A0
    JSR $B83D                   ; C9A3
    LDA #$20                    ; C9A6
    JSR SetStateMajor           ; C9A8
    RTS                         ; C9AB
LC9AC:
    LDA #$03                    ; C9AC
    STA $05D4                   ; C9AE
    LDA #$03                    ; C9B1
    STA $05D5                   ; C9B3
    LDA #$0B                    ; C9B6
    STA $05D1                   ; C9B8
    LDA #$03                    ; C9BB
    STA $05D2                   ; C9BD
    LDA #$02                    ; C9C0
    STA $05D3                   ; C9C2
    LDA #$58                    ; C9C5
    STA $0C06                   ; C9C7
    LDA #$38                    ; C9CA
    STA $0C08                   ; C9CC
    LDA #$00                    ; C9CF
    STA $0C09                   ; C9D1
    STA $0C07                   ; C9D4
    LDA #$00                    ; C9D7
    STA $0C02                   ; C9D9
    JSR $B1FD                   ; C9DC
    LDA #$D8                    ; C9DF
    STA $0C06                   ; C9E1
    LDA #$D4                    ; C9E4
    STA $0C08                   ; C9E6
    LDA #$00                    ; C9E9
    STA $0C09                   ; C9EB
    STA $0C07                   ; C9EE
    JSR $B83D                   ; C9F1
    LDA #$20                    ; C9F4
    JSR SetStateMajor           ; C9F6
    RTS                         ; C9F9
LC9FA:
    LDA #$08                    ; C9FA
    STA $05D4                   ; C9FC
    LDA #$03                    ; C9FF
    STA $05D5                   ; CA01
    LDA #$0B                    ; CA04
    STA $05D1                   ; CA06
    LDA #$03                    ; CA09
    STA $05D2                   ; CA0B
    LDA #$02                    ; CA0E
    STA $05D3                   ; CA10
    LDA #$38                    ; CA13
    STA $0C06                   ; CA15
    LDA #$18                    ; CA18
    STA $0C08                   ; CA1A
    LDA #$00                    ; CA1D
    STA $0C09                   ; CA1F
    .byte $8D,$07,$0C,$A9,$00,$8D,$02,$0C,$20,$FD,$B1,$A9,$D8,$8D,$06,$0C
    .byte $A9,$D4,$8D,$08,$0C,$A9,$00,$8D,$09,$0C,$8D,$07,$0C,$20,$3D,$B8
    .byte $A9,$20,$20,$5E,$E1,$60
LCA48:
    LDA #$06                    ; CA48
    STA $05D4                   ; CA4A
    LDA #$03                    ; CA4D
    STA $05D5                   ; CA4F
    LDA #$0B                    ; CA52
    STA $05D1                   ; CA54
    LDA #$03                    ; CA57
    STA $05D2                   ; CA59
    LDA #$02                    ; CA5C
    STA $05D3                   ; CA5E
    LDA #$28                    ; CA61
    STA $0C06                   ; CA63
    LDA #$A8                    ; CA66
    STA $0C08                   ; CA68
    LDA #$00                    ; CA6B
    STA $0C09                   ; CA6D
    STA $0C07                   ; CA70
    LDA #$00                    ; CA73
    STA $0C02                   ; CA75
    JSR $B1FD                   ; CA78
    LDA #$D8                    ; CA7B
    STA $0C06                   ; CA7D
    LDA #$D4                    ; CA80
    STA $0C08                   ; CA82
    LDA #$00                    ; CA85
    STA $0C09                   ; CA87
    STA $0C07                   ; CA8A
    JSR $B83D                   ; CA8D
    LDA #$20                    ; CA90
    JSR SetStateMajor           ; CA92
    RTS                         ; CA95
LCA96:
    LDA #$00                    ; CA96
    JSR SetStateMajor           ; CA98
    RTS                         ; CA9B
LCA9C:
    LDA $05DD                   ; CA9C
    CMP #$1E                    ; CA9F
    BCC LCAC3                   ; CAA1
    LDA PadHeld                 ; CAA3
    AND #$40                    ; CAA5
    BEQ LCAC3                   ; CAA7
    LDA #$15                    ; CAA9
    STA $0CDF                   ; CAAB
    LDA #$02                    ; CAAE
    STA $05C8                   ; CAB0
    LDA #$01                    ; CAB3
    STA EVTAction,X             ; CAB5
    LDA EVTConvert,X            ; CAB8
    AND #$8F                    ; CABB
    ORA #$80                    ; CABD
    STA EVTConvert,X            ; CABF
    RTS                         ; CAC2
LCAC3:
    RTS                         ; CAC3
    .byte $C6,$CA,$C8,$CA,$CA,$CA,$D3,$CA,$C0,$01,$00,$00,$00,$00,$52,$BD
    .byte $90,$09,$09,$80,$9D,$90,$09,$A9,$58,$9D,$90,$08,$A9,$80,$9D,$A0
    .byte $08,$20,$EB,$ED,$D0,$09,$20,$D4,$EC,$A9,$40,$20,$5E,$E1,$60,$60
LCAF4:
    LDA $09E0,X                 ; CAF4
    AND #$40                    ; CAF7
    BEQ LCB22                   ; CAF9
    LDA $09E0,X                 ; CAFB
    AND #$3F                    ; CAFE
    TAY                         ; CB00
    LDA $09D0,Y                 ; CB01
    CMP #$04                    ; CB04
    BNE LCB22                   ; CB06
    LDA #$00                    ; CB08
    STA $09D0,Y                 ; CB0A
    LDA #$01                    ; CB0D
    STA $0C0A,Y                 ; CB0F
    LDA #$01                    ; CB12
    STA EVTAction,Y             ; CB14
    LDA EVTConvert,Y            ; CB17
    AND #$8F                    ; CB1A
    ORA #$80                    ; CB1C
    STA EVTConvert,Y            ; CB1E
    RTS                         ; CB21
LCB22:
    RTS                         ; CB22
    .byte $25,$CB,$27,$CB,$2B,$CB,$3C,$CB,$35,$CB,$0A,$02,$00,$00,$00,$00
    .byte $0B,$11
    JSR LEDEB                   ; CB35
    BNE LCB3B                   ; CB38
    RTS                         ; CB3A
LCB3B:
    RTS                         ; CB3B
    .byte $48,$CB,$08,$04,$00,$00,$00,$00,$55,$56,$57,$58
    JSR LEDEB                   ; CB48
    BNE LCBA5                   ; CB4B
    JSR ClearObject             ; CB4D
    INC $05E0                   ; CB50
    LDA $05E0                   ; CB53
    CMP #$01                    ; CB56
    BEQ LCB63                   ; CB58
    CMP #$02                    ; CB5A
    BEQ LCB79                   ; CB5C
    CMP #$03                    ; CB5E
    BEQ LCB8F                   ; CB60
    .byte $60
LCB63:
    LDA #$C8                    ; CB63
    STA $0C06                   ; CB65
    LDA #$00                    ; CB68
    STA $0C07                   ; CB6A
    STA $0C09                   ; CB6D
    LDA #$78                    ; CB70
    STA $0C08                   ; CB72
    JSR $B928                   ; CB75
    RTS                         ; CB78
LCB79:
    LDA #$C8                    ; CB79
    STA $0C06                   ; CB7B
    LDA #$00                    ; CB7E
    STA $0C07                   ; CB80
    STA $0C09                   ; CB83
    LDA #$B8                    ; CB86
    STA $0C08                   ; CB88
    JSR $B928                   ; CB8B
    RTS                         ; CB8E
LCB8F:
    LDA #$C8                    ; CB8F
    STA $0C06                   ; CB91
    LDA #$00                    ; CB94
    STA $0C07                   ; CB96
    STA $0C09                   ; CB99
    LDA #$F0                    ; CB9C
    STA $0C08                   ; CB9E
    JSR $B928                   ; CBA1
    RTS                         ; CBA4
LCBA5:
    RTS                         ; CBA5
    .byte $A8,$CB,$AA,$CB,$AE,$CB,$EB,$CB,$B7,$CB,$C0,$01,$00,$00,$00,$00
    .byte $53
    LDA EVTSpeed,X              ; CBB7
    ORA #$80                    ; CBBA
    STA EVTSpeed,X              ; CBBC
    LDA #$50                    ; CBBF
    STA EVTDispY,X              ; CBC1
    LDA #$84                    ; CBC4
    STA EVTDispX,X              ; CBC6
    JSR LEDEB                   ; CBC9
    BNE LCBEA                   ; CBCC
    DEC $061E                   ; CBCE
    LDA $061E                   ; CBD1
    CMP #$00                    ; CBD4
    BEQ LCBE4                   ; CBD6
    JSR ClearAllObjects         ; CBD8
    DEC $05E5                   ; CBDB
    LDA #$40                    ; CBDE
    JSR SetStateMajor           ; CBE0
    RTS                         ; CBE3
LCBE4:
    LDA #$50                    ; CBE4
    JSR SetStateMajor           ; CBE6
    RTS                         ; CBE9
LCBEA:
    RTS                         ; CBEA
    .byte $F4,$CB,$C0,$01,$00,$00,$00,$00,$54,$BD,$90,$09,$09,$80,$9D,$90
    .byte $09,$A9,$70,$9D,$90,$08,$A9,$80,$9D,$A0,$08,$20,$EB,$ED,$D0,$00
    .byte $60,$0E,$CC,$10,$CC,$12,$CC,$1B,$CC,$10,$01,$00,$F0,$00,$00,$54
    LDA EVTYPosiL,X             ; CC1B
    CMP #$7D                    ; CC1E
    BCS LCC2A                   ; CC20
    LDA EVTYPosiL,X             ; CC22
    CMP #$7E                    ; CC25
    BCC LCC2A                   ; CC27
    .byte $60
LCC2A:
    LDA $3F                     ; CC2A
    BNE LCC32                   ; CC2C
    .byte $20,$16,$EA,$60
LCC32:
    LDA $08B0,X                 ; CC32
    CMP #$FF                    ; CC35
    BEQ LCC3E                   ; CC37
    LDA #$80                    ; CC39
    STA $3F                     ; CC3B
    RTS                         ; CC3D
LCC3E:
    RTS                         ; CC3E
    .byte $41,$CC,$43,$CC,$47,$CC,$68,$CC,$52,$CC,$20,$03,$00,$00,$00,$00
    .byte $47,$48,$49,$20,$EB,$ED,$D0,$10,$A9,$01,$9D,$10,$08,$BD,$70,$09
    .byte $29,$8F,$09,$80,$9D,$70,$09,$60,$60,$71,$CC,$20,$01,$00,$00,$00
    .byte $00,$49,$60,$60
LCC73:
    .byte $7D
LCC74:
    .byte $CC,$C3,$CC,$F9,$CC,$3B,$CD,$49,$CD,$28,$88,$38,$88,$48,$88,$48
    .byte $98,$48,$A8,$48,$18,$48,$28,$48,$38,$48,$48,$48,$58,$68,$58,$78
    .byte $58,$88,$58,$98,$58,$A8,$58,$B8,$58,$78,$18,$78,$28,$78,$38,$98
    .byte $A8,$68,$C8,$68,$D8,$68,$E8,$78,$88,$78,$98,$78,$A8,$78,$B8,$78
    .byte $C8,$88,$A8,$A8,$38,$B8,$78,$A8,$78,$A8,$88,$88,$38,$98,$38,$28
    .byte $C8,$38,$C8,$58,$18,$58,$28,$58,$38,$58,$48,$58,$58,$58,$68,$58
    .byte $78,$58,$A8,$58,$B8,$58,$C8,$58,$D8,$58,$E8,$68,$A8,$78,$A8,$78
    .byte $D8,$88,$A8,$88,$D8,$98,$68,$98,$78,$98,$A8,$98,$D8,$A8,$78,$A8
    .byte $D8,$A8,$E8,$B8,$78,$38,$28,$38,$38,$38,$48,$38,$58,$48,$58,$38
    .byte $A8,$38,$B8,$38,$C8,$48,$C8,$58,$58,$58,$C8,$68,$18,$68,$28,$68
    .byte $38,$68,$48,$68,$58,$68,$78,$68,$88,$68,$98,$68,$A8,$68,$B8,$68
    .byte $C8,$78,$B8,$88,$B8,$88,$C8,$88,$98,$98,$98,$A8,$98,$A8,$B8,$B8
    .byte $98,$B8,$B8,$A8,$C8,$68,$68,$58,$38,$68,$38,$78,$38,$88,$38,$98
    .byte $38,$A8,$38,$B8,$38,$38,$48,$38,$58,$38,$68,$38,$78,$38,$88,$38
    .byte $98,$38,$A8,$38,$B8,$38,$C8,$28,$C8,$48,$88,$58,$88,$68,$88,$78
    .byte $88,$88,$88,$98,$88
LCD69:
    .byte $73
LCD6A:
    .byte $CD,$79,$CD,$7F,$CD,$87,$CD,$B9,$CD,$98,$C8,$A8,$C8,$B8,$C8,$98
    .byte $C8,$A8,$C8,$B8,$C8,$88,$28,$98,$28,$A8,$28,$B8,$28,$38,$38,$48
    .byte $18,$48,$28,$48,$38,$48,$48,$48,$58,$48,$68,$48,$78,$48,$88,$48
    .byte $98,$48,$B8,$58,$B8,$68,$88,$78,$88,$68,$B8,$78,$B8,$68,$A8,$A8
    .byte $88,$A8,$98,$A8,$A8,$A8,$B8,$A8,$C8,$A8,$D8,$A8,$E8,$68,$98,$28
    .byte $28,$38,$28,$78,$28,$88,$28,$98,$28,$A8,$28,$B8,$28,$68,$D8,$68
    .byte $E8,$48,$28,$68,$28
LCDCF:
    .byte $D9
LCDD0:
    .byte $CD,$F3,$CD,$1D,$CE,$37,$CE,$61,$CE,$28,$58,$28,$68,$28,$D8,$38
    .byte $A8,$38,$C8,$68,$88,$88,$28,$48,$E8,$88,$78,$A8,$A8,$88,$C8,$88
    .byte $E8,$B8,$88,$28,$28,$28,$68,$28,$B8,$38,$38,$38,$58,$38,$D8,$48
    .byte $98,$68,$68,$68,$78,$68,$C8,$68,$D8,$78,$18,$78,$38,$78,$58,$88
    .byte $28,$88,$78,$B8,$58,$98,$A8,$98,$B8,$A8,$28,$B8,$D8,$28,$88,$38
    .byte $88,$48,$28,$48,$B8,$48,$D8,$78,$28,$78,$58,$78,$88,$88,$48,$88
    .byte $88,$98,$78,$B8,$58,$A8,$E8,$28,$28,$28,$58,$28,$68,$38,$78,$38
    .byte $98,$38,$A8,$28,$C8,$58,$58,$58,$78,$58,$C8,$68,$18,$68,$C8,$68
    .byte $D8,$78,$48,$78,$A8,$88,$28,$98,$78,$98,$98,$98,$C8,$98,$D8,$A8
    .byte $78,$28,$48,$28,$E8,$38,$D8,$48,$68,$48,$B8,$48,$A8,$68,$68,$78
    .byte $D8,$88,$58,$98,$78,$98,$98,$98,$C8,$A8,$38,$A8,$58,$B8,$A8,$B8
    .byte $B8,$B8,$C8
LCE83:
    .byte $8D
LCE84:
    .byte $CE,$A1,$CE,$B5,$CE,$C9,$CE,$DF,$CE,$28,$28,$28,$48,$28,$E8,$28
    .byte $C8,$58,$38,$58,$58,$78,$48,$88,$B8,$98,$E8,$B8,$68,$28,$78,$28
    .byte $D8,$38,$78,$48,$E8,$68,$18,$68,$28,$78,$C8,$A8,$C8,$B8,$48,$B8
    .byte $E8,$48,$38,$48,$48,$58,$78,$48,$E8,$78,$38,$78,$48,$98,$68,$98
    .byte $B8,$A8,$88,$B8,$18,$28,$38,$28,$98,$28,$A8,$38,$E8,$58,$18,$58
    .byte $48,$58,$98,$58,$D8,$88,$A8,$98,$88,$B8,$C8,$28,$18,$28,$58,$38
    .byte $E8,$48,$48,$48,$58,$58,$78,$58,$E8,$78,$98,$88,$78,$A8,$48,$88
    .byte $98
LCEF5:
    .byte $FF
LCEF6:
    .byte $CE,$09,$CF,$15,$CF,$1F,$CF,$2B,$CF,$28,$38,$28,$A8,$28,$98,$58
    .byte $C8,$58,$68,$28,$A8,$28,$E8,$38,$28,$88,$18,$88,$B8,$B8,$18,$28
    .byte $C8,$58,$B8,$B8,$38,$B8,$E8,$B8,$88,$28,$88,$48,$E8,$58,$A8,$68
    .byte $28,$68,$48,$B8,$18,$28,$78,$38,$18,$48,$98,$58,$98,$68,$78,$88
    .byte $48
LCF37:
    .byte $41
LCF38:
    .byte $CF,$47,$CF,$4F,$CF,$55,$CF,$61,$CF,$28,$B8,$38,$E8,$58,$78,$48
    .byte $88,$78,$48,$B8,$68,$B8,$88,$58,$A8,$58,$E8,$B8,$C8,$38,$68,$98
    .byte $E8,$98,$58,$B8,$E8,$98,$58,$48,$C8,$28,$68,$68,$98,$B8,$58,$B8
    .byte $38,$78,$E8
LCF6B:
    .byte $75
LCF6C:
    .byte $CF,$77,$CF,$79,$CF,$81,$CF,$8B,$CF,$58,$A8,$58,$A8,$28,$28,$28
    .byte $48,$78,$C8,$98,$C8,$88,$98,$B8,$D8,$A8,$18,$88,$C8,$58,$28,$88
    .byte $68,$78,$78,$B8,$E8
LCF91:
    .byte $9B
LCF92:
    .byte $CF,$A7,$CF,$B3,$CF,$C7,$CF,$DD,$CF,$78,$D8,$88,$D8,$98,$D8,$A8
    .byte $D8,$B8,$D8,$98,$18,$68,$E8,$78,$E8,$88,$E8,$98,$E8,$A8,$E8,$28
    .byte $18,$78,$78,$88,$A8,$98,$A8,$A8,$A8,$B8,$A8,$78,$18,$88,$18,$98
    .byte $18,$A8,$18,$58,$38,$28,$78,$58,$88,$68,$E8,$88,$E8,$88,$D8,$78
    .byte $E8,$98,$68,$38,$18,$B8,$48,$A8,$48,$98,$48,$28,$38,$38,$38,$48
    .byte $38,$58,$38,$68,$38,$78,$38,$88,$38,$98,$38,$68,$18,$78,$18,$88
    .byte $18,$98,$18,$A8,$18,$B8,$18,$68,$B8,$78,$B8,$88,$B8,$98,$B8,$A8
    .byte $B8,$B8,$B8,$28,$A8,$0F,$D0,$11,$D0,$13,$D0,$15,$D0,$78,$D8,$68
    .byte $E8,$28,$68,$78,$58,$A8,$48,$98,$78,$1D,$D0,$1F,$D0,$21,$D0,$3E
    .byte $D0,$10,$02,$00,$00,$00,$01,$50,$51
LD02B:
    JSR ClearAllObjects         ; D02B
    LDA #$10                    ; D02E
    JSR SetStateMajor           ; D030
    RTS                         ; D033
LD034:
    JSR ClearAllObjects         ; D034
    LDA #$40                    ; D037
    JSR SetStateMajor           ; D039
    RTS                         ; D03C
LD03D:
    RTS                         ; D03D
    LDA PadHeld                 ; D03E
    AND #$80                    ; D040
    BNE LD034                   ; D042
    JSR LCAF4                   ; D044
    LDA EVTXPosiL,X             ; D047
    CMP #$FF                    ; D04A
    BEQ LD02B                   ; D04C
    INC $0583                   ; D04E
    LDA $0583                   ; D051
    CMP #$08                    ; D054
    BNE LD03D                   ; D056
    LDA #$00                    ; D058
    STA $0583                   ; D05A
    INC $0579                   ; D05D
    LDA $0579                   ; D060
    CMP #$20                    ; D063
    BEQ LD03D                   ; D065
    ASL A                       ; D067
    TAY                         ; D068
    LDA LD09E,Y                 ; D069
    STA $02                     ; D06C
    LDA LD09F,Y                 ; D06E
    STA $03                     ; D071
    LDA $057B                   ; D073
    ASL A                       ; D076
    TAY                         ; D077
    LDA LD0DF,Y                 ; D078
    STA $05                     ; D07B
    LDA LD0DE,Y                 ; D07D
    STA $04                     ; D080
    LDA #$01                    ; D082
    STA $06                     ; D084
    LDA #$03                    ; D086
    STA $07                     ; D088
    JSR QueueScreenBlockX2      ; D08A
    INC $057B                   ; D08D
    LDA $057B                   ; D090
    CMP #$04                    ; D093
    BEQ LD098                   ; D095
    RTS                         ; D097
LD098:
    LDA #$00                    ; D098
    STA $057B                   ; D09A
    RTS                         ; D09D
LD09E:
    .byte $C0
LD09F:
    .byte $05,$C2,$05,$C4,$05,$C6,$05,$C8,$05,$CA,$05,$CC,$05,$CE,$05,$D0
    .byte $05,$D2,$05,$D4,$05,$D6,$05,$D8,$05,$DA,$05,$DC,$05,$DE,$05,$E0
    .byte $05,$E2,$05,$E4,$05,$E6,$05,$E8,$05,$EA,$05,$EC,$05,$EE,$05,$F0
    .byte $05,$F2,$05,$F4,$05,$F6,$05,$F8,$05,$FA,$05,$FC,$05,$FE,$05
LD0DE:
    .byte $00
LD0DF:
    .byte $08,$02,$08,$04,$08,$06,$08,$E8,$D0,$EA,$D0,$F2,$D0,$07,$D1,$1C
    .byte $D1,$31,$D1,$FE,$D0,$08,$04,$00,$00,$00,$00,$30,$31,$32,$33,$20
    .byte $EB,$ED,$D0,$03,$20,$16,$EA,$60,$13,$D1,$08,$04,$00,$00,$00,$00
    .byte $36,$37,$38,$39,$20,$EB,$ED,$D0,$03,$20,$16,$EA,$60,$13,$D1,$08
    .byte $04,$00,$00,$00,$00,$24,$25,$26,$27,$20,$EB,$ED,$D0,$03,$20,$16
    .byte $EA,$60,$3D,$D1,$08,$04,$00,$00,$00,$00,$2A,$2B,$2C,$2D,$20,$EB
    .byte $ED,$D0,$03,$20,$16,$EA,$60
LD146:
    LDA $05E5                   ; D146
    ASL A                       ; D149
    TAY                         ; D14A
    LDA LD16A,Y                 ; D14B
    STA $05                     ; D14E
    LDA LD169,Y                 ; D150
    STA $04                     ; D153
    LDA #$06                    ; D155
    STA $03                     ; D157
    LDA #$94                    ; D159
    STA $02                     ; D15B
    LDA #$02                    ; D15D
    STA $06                     ; D15F
    LDA #$02                    ; D161
    STA $07                     ; D163
    JSR QueueScreenBlockX2      ; D165
    RTS                         ; D168
LD169:
    .byte $10
LD16A:
    .byte $09,$94,$08,$98,$08,$14,$09,$18,$09,$75,$D1,$77,$D1,$7F,$D1,$EE
    .byte $D1,$60,$D2,$6D,$D2,$88,$D1,$20,$01,$00,$00,$00,$00,$04
    LDA #$00                    ; D188
    STA $05CF                   ; D18A
    JSR LD49B                   ; D18D
    JSR LD4B3                   ; D190
    INC $0573                   ; D193
    LDA $0573                   ; D196
    CMP #$11                    ; D199
    BEQ LD1AD                   ; D19B
    LDA #$00                    ; D19D
    STA $0910,X                 ; D19F
    LDA #$FF                    ; D1A2
    STA $0920,X                 ; D1A4
    LDA #$FF                    ; D1A7
    STA $0930,X                 ; D1A9
    RTS                         ; D1AC
LD1AD:
    LDA #$00                    ; D1AD
    STA $05CF                   ; D1AF
    JSR LD49B                   ; D1B2
    JSR LD4B3                   ; D1B5
    LDA #$00                    ; D1B8
    STA $0573                   ; D1BA
    LDA $0572                   ; D1BD
    SEC                         ; D1C0
    SBC #$0E                    ; D1C1
    STA $0572                   ; D1C3
    CMP #$00                    ; D1C6
    BCC LD247                   ; D1C8
    LDY $0572                   ; D1CA
    LDA $066D,Y                 ; D1CD
    CMP #$02                    ; D1D0
    BNE LD1D5                   ; D1D2
    RTS                         ; D1D4
LD1D5:
    LDA $0572                   ; D1D5
    CLC                         ; D1D8
    ADC #$1C                    ; D1D9
    STA $0572                   ; D1DB
    LDA #$01                    ; D1DE
    STA EVTAction,X             ; D1E0
    LDA EVTConvert,X            ; D1E3
    AND #$8F                    ; D1E6
    ORA #$80                    ; D1E8
    STA EVTConvert,X            ; D1EA
    RTS                         ; D1ED
    .byte $F7,$D1,$20,$01,$00,$00,$00,$00,$0A
    LDA #$01                    ; D1F7
    STA $05CF                   ; D1F9
    JSR LD49B                   ; D1FC
    JSR LD4B3                   ; D1FF
    INC $0573                   ; D202
    LDA $0573                   ; D205
    CMP #$11                    ; D208
    BEQ LD21C                   ; D20A
    LDA #$00                    ; D20C
    STA $0910,X                 ; D20E
    LDA #$01                    ; D211
    STA $0920,X                 ; D213
    LDA #$00                    ; D216
    STA $0930,X                 ; D218
    RTS                         ; D21B
LD21C:
    LDA #$01                    ; D21C
    STA $05CF                   ; D21E
    JSR LD49B                   ; D221
    JSR LD4B3                   ; D224
    LDA #$00                    ; D227
    STA $0573                   ; D229
    LDA $0572                   ; D22C
    CLC                         ; D22F
    ADC #$0E                    ; D230
    STA $0572                   ; D232
    LDA $0572                   ; D235
    CMP #$8C                    ; D238
    BCS LD247                   ; D23A
    LDY $0572                   ; D23C
    LDA $066D,Y                 ; D23F
    CMP #$02                    ; D242
    BNE LD247                   ; D244
    RTS                         ; D246
LD247:
    LDA $0572                   ; D247
    SEC                         ; D24A
    SBC #$1C                    ; D24B
    STA $0572                   ; D24D
    LDA #$00                    ; D250
    STA EVTAction,X             ; D252
    LDA EVTConvert,X            ; D255
    AND #$8F                    ; D258
    ORA #$80                    ; D25A
    STA EVTConvert,X            ; D25C
    RTS                         ; D25F
    .byte $69,$D2,$10,$01,$00,$00,$00,$00,$FF,$20,$16,$EA,$60,$79,$D2,$08
    .byte $04,$00,$00,$00,$00,$2E,$2F,$34,$35,$20,$EB,$ED,$D0,$04,$20,$16
    .byte $EA,$60,$60,$AD,$CC,$05,$18,$69,$10,$8D,$CD,$05,$C9,$C8,$F0,$F2
    .byte $AD,$1C,$06,$18,$69,$0E,$8D,$AD,$05,$AD,$AD,$05,$C9,$8C,$B0,$45
    .byte $AD,$AD,$05,$A8,$B9,$6D,$06,$C9,$03,$F0,$3A,$A9,$02,$99,$6D,$06
    .byte $BD,$70,$08,$8D,$08,$0C,$BD,$40,$08,$18,$69,$10,$8D,$06,$0C,$A9
    .byte $00,$8D,$07,$0C,$8D,$09,$0C,$A9,$03,$8D,$03,$0C,$20,$E1,$B8,$AD
    .byte $CB,$05,$38,$E9,$08,$8D,$CD,$05,$AD,$CC,$05,$18,$69,$08,$8D,$CE
    .byte $05,$20,$FC,$D3,$60,$60,$AD,$CB,$05,$38,$E9,$10,$8D,$CD,$05,$C9
    .byte $08,$F0,$F2,$AD,$1C,$06,$38,$E9,$01,$8D,$AD,$05,$A8,$B9,$6D,$06
    .byte $C9,$03,$F0,$E1,$A9,$02,$99,$6D,$06,$BD,$70,$08,$38,$E9,$10,$8D
    .byte $08,$0C,$BD,$40,$08,$8D,$06,$0C,$A9,$00,$8D,$07,$0C,$8D,$09,$0C
    .byte $A9,$00,$8D,$03,$0C,$20,$E1,$B8,$AD,$CB,$05,$38,$E9,$18,$8D,$CD
    .byte $05,$AD,$CC,$05,$38,$E9,$08,$8D,$CE,$05,$20,$FC,$D3,$20,$8E,$D7
    .byte $60,$AD,$CB,$05,$18,$69,$10,$8D,$CD,$05,$C9,$F8,$F0,$4D,$AD,$1C
    .byte $06,$18,$69,$01,$8D,$AD,$05,$A8,$B9,$6D,$06,$C9,$03,$F0,$3C,$A9
    .byte $02,$99,$6D,$06,$BD,$70,$08,$18,$69,$10,$8D,$08,$0C,$BD,$40,$08
    .byte $8D,$06,$0C,$A9,$00,$8D,$07,$0C,$8D,$09,$0C,$A9,$01,$8D,$03,$0C
    .byte $20,$E1,$B8,$AD,$CB,$05,$18,$69,$08,$8D,$CD,$05,$AD,$CC,$05,$38
    .byte $E9,$08,$8D,$CE,$05,$20,$FC,$D3,$20,$F4,$D7,$60,$AD,$CC,$05,$38
    .byte $E9,$10,$8D,$CD,$05,$C9,$18,$F0,$F2,$AD,$1C,$06,$38,$E9,$0E,$8D
    .byte $AD,$05,$A8,$B9,$6D,$06,$C9,$03,$F0,$E1,$A9,$02,$99,$6D,$06,$AC
    .byte $AD,$05,$A9,$02,$99,$6D,$06,$BD,$70,$08,$8D,$08,$0C,$BD,$40,$08
    .byte $38,$E9,$10,$8D,$06,$0C,$A9,$00,$8D,$07,$0C,$8D,$09,$0C,$A9,$02
    .byte $8D,$03,$0C,$20,$E1,$B8,$AD,$CB,$05,$38,$E9,$08,$8D,$CD,$05,$AD
    .byte $CC,$05,$38,$E9,$18,$8D,$CE,$05,$20,$FC,$D3,$60,$AD,$CE,$05,$4A
    .byte $4A,$4A,$4A,$4A,$85,$03,$AD,$CE,$05,$4A,$29,$0F,$0A,$0A,$0A,$0A
    .byte $8D,$CE,$05,$AD,$CD,$05,$4A,$4A,$8D,$CD,$05,$AD,$CD,$05,$18,$6D
    .byte $CE,$05,$85,$02,$A9,$09,$85,$05,$A9,$08,$85,$04,$A9,$02,$85,$06
    .byte $A9,$02,$85,$07,$20,$20,$C4,$60,$AD,$CF,$05,$C9,$01,$F0,$14,$AD
    .byte $73,$05,$C9,$08,$B0,$09,$AD,$72,$05,$18,$69,$0E,$8D,$72,$05,$20
    .byte $67,$D4,$60,$AD,$73,$05,$C9,$08,$B0,$09,$AD,$72,$05,$38,$E9,$0E
    .byte $8D,$72,$05,$20,$67,$D4,$60,$AD,$72,$05,$C9,$7E,$B0,$12,$AD,$72
    .byte $05,$0A,$A8,$B9,$B0,$B2,$8D,$CB,$05,$B9,$AF,$B2,$8D,$CC,$05,$60
    .byte $AD,$72,$05,$38,$E9,$7E,$8D,$AD,$05,$AD,$AD,$05,$0A,$A8,$B9,$AC
    .byte $B3,$8D,$CB,$05,$B9,$AB,$B3,$8D,$CC,$05,$60
LD49B:
    LDA $09E0,X                 ; D49B
    AND #$40                    ; D49E
    BEQ LD509                   ; D4A0
    .byte $BD,$E0,$09,$29,$3F,$A8,$B9,$D0,$09,$C9,$03,$D0,$5A,$20,$CB,$D4
    .byte $60
LD4B3:
    LDA $09E0,X                 ; D4B3
    AND #$40                    ; D4B6
    BEQ LD509                   ; D4B8
    .byte $BD,$E0,$09,$29,$3F,$A8,$B9,$D0,$09,$C9,$02,$D0,$42,$20,$CB,$D4
    .byte $60,$A9,$15,$8D,$DF,$0C,$A9,$03,$99,$10,$08,$B9,$70,$09,$29,$8F
    .byte $09,$80,$99,$70,$09,$A9,$00,$99,$D0,$09,$A9,$03,$9D,$10,$08,$BD
    .byte $70,$09,$29,$8F,$09,$80,$9D,$70,$09,$20,$38,$D4,$AD,$72,$05,$8D
    .byte $1C,$06,$20,$E6,$D2,$20,$41,$D3,$20,$9C,$D3,$20,$83,$D2,$60
LD509:
    RTS                         ; D509
    .byte $0C,$D5,$0E,$D5,$16,$D5,$83,$D5,$F9,$D5,$06,$D6,$22,$D5,$10,$04
    .byte $00,$00,$00,$00,$00,$01,$02,$01,$A9,$00,$8D,$1A,$06,$20,$1C,$D6
    .byte $20,$34,$D6,$EE,$19,$06,$AD,$19,$06,$C9,$11,$F0,$10,$A9,$00,$9D
    .byte $10,$09,$A9,$FF,$9D,$20,$09,$A9,$FF,$9D,$30,$09,$60,$20,$1C,$D6
    .byte $20,$34,$D6,$A9,$00,$8D,$19,$06,$AD,$1B,$06,$38,$E9,$0E,$8D,$1B
    .byte $06,$C9,$00,$90,$7B,$AC,$1B,$06,$B9,$6D,$06,$C9,$02,$D0,$01,$60
    .byte $AD,$1B,$06,$18,$69,$1C,$8D,$1B,$06,$A9,$01,$9D,$10,$08,$BD,$70
    .byte $09,$29,$8F,$09,$80,$9D,$70,$09,$60,$8F,$D5,$10,$04,$00,$00,$00
    .byte $00,$0C,$0D,$0E,$0D,$A9,$01,$8D,$1A,$06,$20,$1C,$D6,$20,$34,$D6
    .byte $EE,$19,$06,$AD,$19,$06,$C9,$11,$F0,$10,$A9,$00,$9D,$10,$09,$A9
    .byte $01,$9D,$20,$09,$A9,$00,$9D,$30,$09,$60,$20,$1C,$D6,$20,$34,$D6
    .byte $A9,$00,$8D,$19,$06,$AD,$1B,$06,$18,$69,$0E,$8D,$1B,$06,$AD,$1B
    .byte $06,$C9,$8C,$B0,$0B,$AC,$1B,$06,$B9,$6D,$06,$C9,$02,$D0,$01,$60
    .byte $20,$1C,$D6,$20,$34,$D6,$AD,$1B,$06,$38,$E9,$1C,$8D,$1B,$06,$A9
    .byte $00,$9D,$10,$08,$BD,$70,$09,$29,$8F,$09,$80,$9D,$70,$09,$60,$02
    .byte $D6,$10,$01,$00,$00,$00,$00,$FF,$20,$16,$EA,$60,$12,$D6,$08,$04
    .byte $00,$00,$00,$00,$2E,$2F,$34,$35,$20,$EB,$ED,$D0,$04,$20,$16,$EA
    .byte $60,$60,$BD,$E0,$09,$29,$40,$F0,$67,$BD,$E0,$09,$29,$3F,$A8,$B9
    .byte $D0,$09,$C9,$03,$D0,$5A,$20,$4C,$D6,$60,$BD,$E0,$09,$29,$40,$F0
    .byte $4F,$BD,$E0,$09,$29,$3F,$A8,$B9,$D0,$09,$C9,$02,$D0,$42,$20,$4C
    .byte $D6,$60,$A9,$15,$8D,$DF,$0C,$A9,$03,$99,$10,$08,$B9,$70,$09,$29
    .byte $8F,$09,$80,$99,$70,$09,$A9,$00,$99,$D0,$09,$A9,$03,$9D,$10,$08
    .byte $BD,$70,$09,$29,$8F,$09,$80,$9D,$70,$09,$20,$8B,$D6,$AD,$1B,$06
    .byte $8D,$1C,$06,$20,$E6,$D2,$20,$41,$D3,$20,$9C,$D3,$20,$83,$D2,$60
    .byte $60,$AD,$1A,$06,$C9,$01,$F0,$14,$AD,$19,$06,$C9,$08,$B0,$09,$AD
    .byte $1B,$06,$18,$69,$0E,$8D,$1B,$06,$20,$BA,$D6,$60,$AD,$19,$06,$C9
    .byte $08,$B0,$09,$AD,$1B,$06,$38,$E9,$0E,$8D,$1B,$06,$20,$BA,$D6,$60
    .byte $AD,$1B,$06,$C9,$7E,$B0,$12,$AD,$1B,$06,$0A,$A8,$B9,$B0,$B2,$8D
    .byte $CB,$05,$B9,$AF,$B2,$8D,$CC,$05,$60,$AD,$1B,$06,$38,$E9,$7E,$8D
    .byte $AD,$05,$AD,$AD,$05,$0A,$A8,$B9,$AC,$B3,$8D,$CB,$05,$B9,$AB,$B3
    .byte $8D,$CC,$05,$60,$A9,$00,$8D,$79,$05,$A9,$FF,$8D,$7B,$05,$A9,$0A
    .byte $8D,$84,$05,$AD,$E5,$05,$0A,$A8,$B9,$07,$D0,$85,$00,$B9,$08,$D0
    .byte $85,$01,$AD,$79,$05,$0A,$A8,$B1,$00,$8D,$7D,$05,$C8,$B1,$00,$8D
    .byte $7C,$05,$20,$42,$B4,$AD,$79,$05,$CD,$14,$06,$D0,$D1,$60,$EE,$79
    .byte $05,$AD,$79,$05,$CD,$7B,$05,$D0,$0C,$60,$A9,$00,$8D,$79,$05,$AD
    .byte $1D,$06,$8D,$7B,$05,$AD,$E5,$05,$0A,$A8,$B9,$07,$D0,$85,$00,$B9
    .byte $08,$D0,$85,$01,$AD,$79,$05,$0A,$A8,$B1,$00,$8D,$7D,$05,$C8,$B1
    .byte $00,$8D,$7C,$05,$20,$9E,$B9,$AD,$89,$05,$C9,$00,$D0,$C0,$A9,$0B
    .byte $85,$05,$A9,$00,$85,$04,$AD,$87,$05,$C9,$01,$F0,$08,$A9,$0B,$85
    .byte $05,$A9,$80,$85,$04,$20,$D1,$B7,$EE,$79,$05,$AD,$79,$05,$CD,$7B
    .byte $05,$D0,$B2,$60,$AD,$AD,$05,$38,$E9,$0E,$8D,$1F,$06,$A8,$B9,$6D
    .byte $06,$C9,$04,$D0,$54,$A9,$02,$99,$6D,$06,$AD,$CB,$05,$38,$E9,$10
    .byte $8D,$08,$0C,$8D,$C2,$05,$AD,$CC,$05,$38,$E9,$10,$8D,$06,$0C,$8D
    .byte $C3,$05,$A9,$00,$8D,$07,$0C,$8D,$09,$0C,$A9,$04,$8D,$03,$0C,$20
    .byte $21,$B8,$AD,$CB,$05,$38,$E9,$18,$8D,$8E,$05,$AD,$CC,$05,$38,$E9
    .byte $18,$8D,$8D,$05,$A9,$09,$85,$05,$A9,$08,$85,$04,$20,$EE,$A6,$20
    .byte $35,$A9,$AD,$C6,$05,$8D,$20,$06,$60,$60,$AD,$AD,$05,$38,$E9,$0E
    .byte $8D,$1F,$06,$A8,$B9,$6D,$06,$C9,$04,$D0,$54,$A9,$02,$99,$6D,$06
    .byte $AD,$CB,$05,$18,$69,$10,$8D,$08,$0C,$8D,$C2,$05,$AD,$CC,$05,$38
    .byte $E9,$10,$8D,$06,$0C,$8D,$C3,$05,$A9,$00,$8D,$07,$0C,$8D,$09,$0C
    .byte $A9,$04,$8D,$03,$0C,$20,$21,$B8,$AD,$CB,$05,$18,$69,$08,$8D,$8E
    .byte $05,$AD,$CC,$05,$38,$E9,$18,$8D,$8D,$05,$A9,$09,$85,$05,$A9,$08
    .byte $85,$04,$20,$EE,$A6,$20,$35,$A9,$AD,$C6,$05,$8D,$20,$06,$60,$60
    .byte $5C,$D8,$5E,$D8,$66,$D8,$70,$D8,$1B,$D9,$CA,$D8,$6F,$D8,$06,$01
    .byte $00,$00,$00,$00,$FF,$60,$7D,$D8,$06,$04,$00,$00,$00,$00,$03,$09
    .byte $0F,$15
LD87C:
    RTS                         ; D87C
    LDA $05E2                   ; D87D
    CMP #$01                    ; D880
    BNE LD8A6                   ; D882
    LDA $057A                   ; D884
    CMP #$04                    ; D887
    BNE LD89A                   ; D889
    LDA $0582                   ; D88B
    CMP #$04                    ; D88E
    BCC LD87C                   ; D890
    LDA #$00                    ; D892
    STA $05E2                   ; D894
    JMP LD8A6                   ; D897
LD89A:
    LDA $0582                   ; D89A
    CMP #$09                    ; D89D
    BCC LD87C                   ; D89F
    LDA #$00                    ; D8A1
    STA $05E2                   ; D8A3
LD8A6:
    INC $05B9                   ; D8A6
    LDA $05B9                   ; D8A9
    CMP #$09                    ; D8AC
    BCS LD8C6                   ; D8AE
    LDA #$00                    ; D8B0
    STA $0910,X                 ; D8B2
    LDA #$02                    ; D8B5
    STA $0920,X                 ; D8B7
    LDA #$00                    ; D8BA
    STA $0930,X                 ; D8BC
    LDA $05BE                   ; D8BF
    STA $05C9                   ; D8C2
    RTS                         ; D8C5
LD8C6:
    JSR $A789                   ; D8C6
    RTS                         ; D8C9
    .byte $D3,$D8,$08,$04,$00,$00,$00,$00,$FF
    LDA #$00                    ; D8D3
    STA $05B4                   ; D8D5
    STA $05B9                   ; D8D8
    LDA #$01                    ; D8DB
    STA $0571                   ; D8DD
    LDA $05BA                   ; D8E0
    CMP #$01                    ; D8E3
    BNE LD901                   ; D8E5
    LDA #$02                    ; D8E7
    LDY $05BC                   ; D8E9
    STA $066D,Y                 ; D8EC
    LDY $05BE                   ; D8EF
    LDA #$00                    ; D8F2
    STA $05E8,Y                 ; D8F4
    STA $05FE,Y                 ; D8F7
    STA $05B9                   ; D8FA
    JSR ClearObject             ; D8FD
    RTS                         ; D900
LD901:
    LDA #$02                    ; D901
    LDY $05B6                   ; D903
    STA $066D,Y                 ; D906
    LDY $05B8                   ; D909
    LDA #$00                    ; D90C
    STA $05E8,Y                 ; D90E
    STA $05FE,Y                 ; D911
    STA $05B4                   ; D914
    JSR ClearObject             ; D917
    RTS                         ; D91A
    .byte $24,$D9,$06,$04,$00,$00,$00,$00,$FF,$60
LD925:
    LDA $061E                   ; D925
    CMP #$02                    ; D928
    BEQ LD948                   ; D92A
    LDA #$06                    ; D92C
    STA $03                     ; D92E
    LDA #$AC                    ; D930
    STA $02                     ; D932
    LDA #$08                    ; D934
    STA $05                     ; D936
    LDA #$40                    ; D938
    STA $04                     ; D93A
    LDA #$01                    ; D93C
    STA $06                     ; D93E
    LDA #$01                    ; D940
    STA $07                     ; D942
    JSR QueueScreenBlockX2      ; D944
    RTS                         ; D947
LD948:
    LDA #$06                    ; D948
    STA $03                     ; D94A
    LDA #$AC                    ; D94C
    STA $02                     ; D94E
    LDA #$08                    ; D950
    STA $05                     ; D952
    LDA #$42                    ; D954
    STA $04                     ; D956
    LDA #$01                    ; D958
    STA $06                     ; D95A
    LDA #$01                    ; D95C
    STA $07                     ; D95E
    JSR QueueScreenBlockX2      ; D960
    RTS                         ; D963
    .byte $66,$D9,$68,$D9,$6C,$D9,$7C,$D9,$76,$D9,$06,$02,$00,$00,$00,$00
    .byte $28,$29,$20,$EB,$ED,$D0,$00,$60,$85,$D9,$10,$01,$00,$00,$00,$00
    .byte $FF,$20,$16,$EA,$A9,$02,$85,$03,$A9,$28,$85,$02,$A9,$09,$85,$05
    .byte $A9,$08,$85,$04,$A9,$02,$85,$06,$A9,$02,$85,$07,$20,$20,$C4,$60
LD9A4:
    LDA $09E0,X                 ; D9A4
    AND #$40                    ; D9A7
    BEQ LD9F2                   ; D9A9
    LDA $09E0,X                 ; D9AB
    AND #$3F                    ; D9AE
    TAY                         ; D9B0
    LDA $09D0,Y                 ; D9B1
    CMP #$07                    ; D9B4
    BNE LD9F2                   ; D9B6
    .byte $A9,$12,$8D,$DF,$0C,$A9,$00,$8D,$C8,$05,$A9,$01,$99,$10,$08,$B9
    .byte $70,$09,$29,$8F,$09,$80,$99,$70,$09,$A9,$00,$99,$D0,$09,$A9,$06
    .byte $85,$03,$A9,$2A,$85,$02,$A9,$08,$85,$05,$A9,$1C,$85,$04,$A9,$02
    .byte $85,$06,$A9,$01,$85,$07,$20,$20,$C4,$60
LD9F2:
    RTS                         ; D9F2
LD9F3:
    JSR $B876                   ; D9F3
    RTS                         ; D9F6
    .byte $03,$DA,$03,$04,$00,$00,$00,$00,$03,$09,$0F,$15,$EE,$21,$06,$AD
    .byte $21,$06,$C9,$09,$B0,$10,$A9,$00,$9D,$10,$09,$A9,$02,$9D,$20,$09
    .byte $A9,$00,$9D,$30,$09,$60,$20,$21,$DA,$60,$AD,$1F,$06,$18,$69,$0E
    .byte $8D,$1F,$06,$AC,$1F,$06,$B9,$6D,$06,$C9,$02,$F0,$31,$AD,$1F,$06
    .byte $38,$E9,$1C,$8D,$1F,$06,$A9,$04,$AC,$1F,$06,$99,$6D,$06,$A9,$16
    .byte $8D,$DF,$0C,$AC,$20,$06,$BD,$70,$08,$99,$E8,$05,$BD,$40,$08,$99
    .byte $FE,$05,$20,$5E,$A6,$20,$16,$EA,$A9,$00,$8D,$21,$06,$60,$AD,$1F
    .byte $06,$18,$69,$0E,$8D,$1F,$06,$A9,$02,$AC,$1F,$06,$99,$6D,$06,$AD
    .byte $1F,$06,$18,$69,$0E,$8D,$1F,$06,$A9,$00,$8D,$21,$06,$A9,$04,$9D
    .byte $10,$08,$BD,$70,$09,$29,$8F,$09,$80,$9D,$70,$09,$60
LDA94:
    LDA $09E0,X                 ; DA94
    AND #$40                    ; DA97
    BEQ LDAEB                   ; DA99
    LDA $09E0,X                 ; DA9B
    AND #$3F                    ; DA9E
    TAY                         ; DAA0
    LDA $09D0,Y                 ; DAA1
    CMP #$04                    ; DAA4
    BNE LDAEB                   ; DAA6
    .byte $20,$BD,$DA,$60
LDAAC:
    LDA $09E0,X                 ; DAAC
    AND #$3F                    ; DAAF
    TAY                         ; DAB1
    LDA $09D0,Y                 ; DAB2
    CMP #$06                    ; DAB5
    BNE LDAEB                   ; DAB7
    .byte $20,$BD,$DA,$60,$A9,$15,$8D,$DF,$0C,$A9,$02,$8D,$C8,$05,$A9,$00
    .byte $99,$D0,$09,$A9,$02,$99,$10,$08,$B9,$70,$09,$29,$8F,$09,$80,$99
    .byte $70,$09,$A9,$01,$9D,$10,$08,$BD,$70,$09,$29,$8F,$09,$80,$9D,$70
    .byte $09,$60
LDAEB:
    RTS                         ; DAEB
LDAEC:
    LDA #$01                    ; DAEC
    STA $05E4                   ; DAEE
    INC $05C8                   ; DAF1
    LDA #$01                    ; DAF4
    STA EVTAction,Y             ; DAF6
    LDA EVTConvert,Y            ; DAF9
    AND #$8F                    ; DAFC
    ORA #$80                    ; DAFE
    STA EVTConvert,Y            ; DB00
    LDA #$00                    ; DB03
    STA $09D0,Y                 ; DB05
    LDA #$01                    ; DB08
    STA EVTAction,X             ; DB0A
    LDA EVTConvert,X            ; DB0D
    AND #$8F                    ; DB10
    ORA #$80                    ; DB12
    STA EVTConvert,X            ; DB14
    RTS                         ; DB17
LDB18:
    LDA $09D0,Y                 ; DB18
    CMP #$08                    ; DB1B
    BNE LDB91                   ; DB1D
    LDA $05C8                   ; DB1F
    CMP #$01                    ; DB22
    BNE LDB2F                   ; DB24
    LDA #$15                    ; DB26
    STA $0CDF                   ; DB28
    JSR LDAEC                   ; DB2B
    RTS                         ; DB2E
LDB2F:
    LDA #$13                    ; DB2F
    STA $0CDF                   ; DB31
    JSR LDAEC                   ; DB34
    RTS                         ; DB37
LDB38:
    LDA $09E0,X                 ; DB38
    AND #$40                    ; DB3B
    BEQ LDB91                   ; DB3D
    LDA $09E0,X                 ; DB3F
    AND #$3F                    ; DB42
    TAY                         ; DB44
    LDA $09D0,Y                 ; DB45
    CMP #$02                    ; DB48
    BNE LDB18                   ; DB4A
    LDA $05C8                   ; DB4C
    CMP #$01                    ; DB4F
    BNE LDB5C                   ; DB51
    .byte $A9,$15,$8D,$DF,$0C,$20,$65,$DB,$60
LDB5C:
    LDA #$13                    ; DB5C
    STA $0CDF                   ; DB5E
    JSR LDB65                   ; DB61
    RTS                         ; DB64
LDB65:
    LDA #$01                    ; DB65
    STA $05E4                   ; DB67
    INC $05C8                   ; DB6A
    LDA #$03                    ; DB6D
    STA EVTAction,Y             ; DB6F
    LDA EVTConvert,Y            ; DB72
    AND #$8F                    ; DB75
    ORA #$80                    ; DB77
    STA EVTConvert,Y            ; DB79
    LDA #$00                    ; DB7C
    STA $09D0,Y                 ; DB7E
    LDA #$01                    ; DB81
    STA EVTAction,X             ; DB83
    LDA EVTConvert,X            ; DB86
    AND #$8F                    ; DB89
    ORA #$80                    ; DB8B
    STA EVTConvert,X            ; DB8D
    RTS                         ; DB90
LDB91:
    RTS                         ; DB91
    .incbin "baserom.bin", $3DDB92, $046E   ; 0% read by CPU
