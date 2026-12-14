; Wake the Baby -- bank $12E, file $25C000-$25DFFF, CPU $C000-$DFFF
; code 3480 bytes, CPU data 337, graphics 0, untouched 5330
.segment "BANK_12E"

    .byte $06
LC001:
    .addr LC005                 ; C001
    .addr LC091                 ; C003
LC005:
    .byte $01,$02,$20,$0F,$00,$02,$00,$00,$00,$00
    .addr LC011                 ; C00F
LC011:
    .byte $33,$00,$20,$00,$02,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $22,$00,$3C,$00,$38,$00,$27,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $23,$00,$36,$00,$35,$00,$17,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $13,$00,$25,$00,$37,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
LC091:
    .byte $01,$02,$20,$0F,$04,$06,$00,$00,$02,$00
    .addr LC09D                 ; C09B
LC09D:
    .byte $2B,$00,$02,$00,$36,$00,$25,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$3C,$00,$38,$00,$22,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $27,$00,$35,$00,$20,$00,$33,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00
    .byte $23,$00,$37,$00
LC101:
    .byte $19
LC102:
    .byte $00,$2A,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E
    .byte $00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$0E,$00,$1F,$C1,$01,$12,$01
    .byte $80,$04,$90,$05,$90
RunGame:
; called by the main loop, never returns: InitGame, RunInstructionScreen, PlayLevels, forever
    LDA #$48                    ; C127
    STA Reg2010_Shadow          ; C129
    LDA #$00                    ; C12B
    STA Reg4106_Shadow          ; C12D
    JSR SetSprites8x8           ; C12F
    LDA #$05                    ; C132
    STA AddrA000Bank            ; C134
    JSR MapRomA000              ; C136
    LDA #$04                    ; C139
    STA Addr8000Bank            ; C13B
    JSR MapRom8000              ; C13D
    JSR InitGame                ; C140
    JSR RunInstructionScreen    ; C143
    JSR PlayLevels              ; C146
    JMP RunGame                 ; C149
    .byte $60
InitGame:
; level $0802 = 0, play state 0, baby 0, all six items held ($0832-$0837 = 1), wipe position $00A0
    LDA #$00                    ; C14D
    STA $0802                   ; C14F
    LDA #$00                    ; C152
    STA $0801                   ; C154
    LDA #$00                    ; C157
    STA $0803                   ; C159
    LDY #$00                    ; C15C
    LDA #$01                    ; C15E
    STA $0832,Y                 ; C160
    INY                         ; C163
    STA $0832,Y                 ; C164
    INY                         ; C167
    STA $0832,Y                 ; C168
    INY                         ; C16B
    STA $0832,Y                 ; C16C
    INY                         ; C16F
    STA $0832,Y                 ; C170
    INY                         ; C173
    STA $0832,Y                 ; C174
    LDA #$A0                    ; C177
    STA $0821                   ; C179
    LDA #$00                    ; C17C
    STA $0822                   ; C17E
    LDA #$00                    ; C181
    STA $0823                   ; C183
    RTS                         ; C186
RunInstructionScreen:
; stage 0: WipeScreenStep to the end, then RevealScreenStep and SelectBabyFromPad each frame until A
    LDA #$00                    ; C187
    STA $58                     ; C189
    LDA #$00                    ; C18B
    STA $59                     ; C18D
    LDA #$00                    ; C18F
    JSR LoadStageNumber         ; C191
LC194:
    LDA $0822                   ; C194
    CMP #$02                    ; C197
    BCS LC1A4                   ; C199
    JSR WipeScreenStep          ; C19B
    JSR EndFrame                ; C19E
    JMP LC194                   ; C1A1
LC1A4:
    LDA #$A0                    ; C1A4
    STA $0821                   ; C1A6
    LDA #$00                    ; C1A9
    STA $0822                   ; C1AB
    LDA #$04                    ; C1AE
    STA Addr8000Bank            ; C1B0
    JSR MapRom8000              ; C1B2
    LDA #$00                    ; C1B5
    STA $00                     ; C1B7
    LDA #$00                    ; C1B9
    STA $01                     ; C1BB
    LDA #$0C                    ; C1BD
    STA $B9                     ; C1BF
    JSR SetSpriteChrBanks       ; C1C1
    LDA #$6D                    ; C1C4
    STA $04                     ; C1C6
    LDA #$89                    ; C1C8
    STA $05                     ; C1CA
    JSR LoadPaletteBlocks       ; C1CC
    LDA #$01                    ; C1CF
    STA $05CD                   ; C1D1
    JSR ReleasePaletteHold      ; C1D4
LC1D7:
    JSR JmpClrACTFun            ; C1D7
    JSR RevealScreenStep        ; C1DA
    JSR JmpBiosKeyFun           ; C1DD
    JSR SelectBabyFromPad       ; C1E0
    JSR EndFrame                ; C1E3
    LDA PadPressed              ; C1E6
    AND #$80                    ; C1E8
    BNE LC1EF                   ; C1EA
    JMP LC1D7                   ; C1EC
LC1EF:
    JSR EndFrame                ; C1EF
    JSR BlackOutScreen          ; C1F2
    RTS                         ; C1F5
PlayLevels:
; PlayLevel again while time is left ($081A) and the level $0802 is below $15
    JSR PlayLevel               ; C1F6
    LDA $081A                   ; C1F9
    BEQ LC208                   ; C1FC
    LDA $0802                   ; C1FE
    CMP #$15                    ; C201
    BCS LC208                   ; C203
    JMP PlayLevels              ; C205
LC208:
    RTS                         ; C208
PlayLevel:
; LoadLevel, stage 1, level banner, then a jump table on the play state $0801 each frame
    JSR LoadLevel               ; C209
    LDA #$00                    ; C20C
    STA $58                     ; C20E
    LDA #$00                    ; C210
    STA $59                     ; C212
    LDA #$01                    ; C214
    JSR LoadStageNumber         ; C216
    LDA #$00                    ; C219
    STA $05CD                   ; C21B
    LDA #$04                    ; C21E
    STA Addr8000Bank            ; C220
    JSR MapRom8000              ; C222
    LDA #$00                    ; C225
    STA $00                     ; C227
    LDA #$00                    ; C229
    STA $01                     ; C22B
    LDA #$0C                    ; C22D
    STA $B9                     ; C22F
    JSR SetSpriteChrBanks       ; C231
    LDA #$6D                    ; C234
    STA $04                     ; C236
    LDA #$89                    ; C238
    STA $05                     ; C23A
    JSR LoadPaletteBlocks       ; C23C
    JSR ReleasePaletteHold      ; C23F
LC242:
    JSR JmpClrACTFun            ; C242
    JSR ShowLevelBanner         ; C245
    LDA $0818                   ; C248
    BEQ LC253                   ; C24B
    JSR EndFrame                ; C24D
    JMP LC242                   ; C250
LC253:
    JSR JmpClrACTFun            ; C253
    JSR JmpBiosKeyFun           ; C256
    LDA $0801                   ; C259
    JSR JumpTableA              ; C25C
    .word PlayStateRun          ; C25F
; data region $25C261-$25C26A (table): jump table of 6 words after JSR JumpTableA at $C25C (bank 12E), entries 1,2,3,4,5 not taken in recorded play; their targets $C283, $C28C, $C295, $C2A7, $C29E decoded as code
    .word PlayStatePaused       ; C261
    .word PlayStateCleared      ; C263
    .word PlayStateTimeUp       ; C265
    .word PlayStateExit         ; C267
    .word PlayStateAllDone      ; C269
PlayStateRun:
; state 0: DrawNextPiece, UpdatePieces, UpdateCryTimer, UpdateBabyPortrait, UpdateItemColumn, CheckBabyOut
    JSR DrawNextPiece           ; C26B
    JSR UpdatePieces            ; C26E
    JSR UpdateCryTimer          ; C271
    JSR UpdateBabyPortrait      ; C274
    JSR UpdateItemColumn        ; C277
    JSR CheckBabyOut            ; C27A
    JSR EndFrame                ; C27D
    JMP LC253                   ; C280
PlayStatePaused:
; state 1: DrawPauseBanner
    JSR DrawPauseBanner         ; C283
    JSR EndFrame                ; C286
    JMP LC253                   ; C289
PlayStateCleared:
; state 2: AdvanceLevel
    JSR AdvanceLevel            ; C28C
    JSR EndFrame                ; C28F
    JMP LC253                   ; C292
PlayStateTimeUp:
; state 3: ShowTimeUp
    JSR ShowTimeUp              ; C295
    JSR EndFrame                ; C298
    JMP LC253                   ; C29B
PlayStateAllDone:
; state 5: ShowAllLevelsDone
    JSR ShowAllLevelsDone       ; C29E
    JSR EndFrame                ; C2A1
    JMP LC253                   ; C2A4
PlayStateExit:
; state 4: BlackOutScreen and return to PlayLevels
    JSR BlackOutScreen          ; C2A7
    RTS                         ; C2AA
DrawPauseBanner:
; sprite 2 at $80/$80; Start returns to state 0
    LDA #$02                    ; C2AB
    LDX #$80                    ; C2AD
    LDY #$80                    ; C2AF
    JSR DrawSpriteAt            ; C2B1
    LDA PadPressed              ; C2B4
    AND #$10                    ; C2B6
    BEQ LC2BF                   ; C2B8
    LDA #$00                    ; C2BA
    STA $0801                   ; C2BC
LC2BF:
    RTS                         ; C2BF
AdvanceLevel:
; level $0802 + 1, sound $15, state 4; state 5 after level $16
    INC $0802                   ; C2C0
    LDA #$04                    ; C2C3
    STA $0801                   ; C2C5
    LDA #$15                    ; C2C8
    STA $05CD                   ; C2CA
    LDA $0802                   ; C2CD
    CMP #$16                    ; C2D0
    BCC LC2D9                   ; C2D2
    LDA #$05                    ; C2D4
    STA $0801                   ; C2D6
LC2D9:
    RTS                         ; C2D9
ShowAllLevelsDone:
; sprite 7 at $80/$80; A sets state 4; goes on into ShowTimeUp
    LDA #$07                    ; C2DA
    LDX #$80                    ; C2DC
    LDY #$80                    ; C2DE
    JSR DrawSpriteAt            ; C2E0
    LDA PadPressed              ; C2E3
    AND #$80                    ; C2E5
    BEQ ShowTimeUp              ; C2E7
    LDA #$04                    ; C2E9
    STA $0801                   ; C2EB
ShowTimeUp:
; sprite 4 at $80/$80 and the baby's portrait tiles (table $AD2D by baby $0803); A sets state 4
    LDA #$04                    ; C2EE
    LDX #$80                    ; C2F0
    LDY #$80                    ; C2F2
    JSR DrawSpriteAt            ; C2F4
    LDY $0803                   ; C2F7
    LDA B12D_AD2D,Y             ; C2FA
    STA $04                     ; C2FD
; data region $25C2FF-$25C31F (code): code that decoded code at $C2FD (bank 12E) branches, falls or calls into; not decoded by disasm.py
    .byte $A9,$05,$85,$05,$A9,$21,$85,$02,$A9,$01,$85,$03,$A9,$04,$85,$06
    .byte $85,$07,$20,$50,$E9,$A5,$34,$29,$80,$F0,$05,$A9,$04,$8D,$01,$08
    .byte $60
LoadLevel:
; copies the level's 64-cell piece map to $08A0 and occupancy map to $0860 (pointer tables at $A56B/$A001 by level), resets the counters, cursor $50/$50, banner time $A1, time left 20
    LDA $0802                   ; C320
    ASL A                       ; C323
    TAY                         ; C324
    LDA B12D_A56B,Y             ; C325
    STA $BB                     ; C328
    LDA B12D_A001,Y             ; C32A
    STA $BF                     ; C32D
    INY                         ; C32F
    LDA B12D_A56B,Y             ; C330
    STA $BC                     ; C333
    LDA B12D_A001,Y             ; C335
    STA $C0                     ; C338
    LDY #$00                    ; C33A
    JMP LC340                   ; C33C
LC33F:
    INY                         ; C33F
LC340:
    LDA ($BB),Y                 ; C340
    STA EVTDispX,Y              ; C342
    LDA ($BF),Y                 ; C345
    STA $0860,Y                 ; C347
    CPY #$40                    ; C34A
    BCC LC33F                   ; C34C
    LDA #$00                    ; C34E
    STA EVTType                 ; C350
    STA $0809                   ; C353
    STA $080A                   ; C356
    STA $080B                   ; C359
    STA $0819                   ; C35C
    STA $081B                   ; C35F
    STA $0816                   ; C362
    STA $0801                   ; C365
    STA EVTAction               ; C368
    STA $0830                   ; C36B
    STA $0820                   ; C36E
    STA $0838                   ; C371
    LDA #$50                    ; C374
    STA $0805                   ; C376
    STA $0806                   ; C379
    LDA #$A1                    ; C37C
    STA $0818                   ; C37E
    LDA #$14                    ; C381
    STA $081A                   ; C383
    LDA #$21                    ; C386
    STA $083A                   ; C388
    RTS                         ; C38B
DrawNextPiece:
; one piece per frame from the cell counter $0800 (up to $38): queues its tiles by type (type 1, the awake baby's pram, by baby $0803)
    LDA EVTType                 ; C38C
    CMP #$38                    ; C38F
    BCS LC3ED                   ; C391
    INC EVTType                 ; C393
    LDY EVTType                 ; C396
    LDA EVTDispX,Y              ; C399
    BEQ LC3ED                   ; C39C
    LDA EVTDispX,Y              ; C39E
    CMP #$01                    ; C3A1
    BEQ LC3CB                   ; C3A3
    LDA B12D_AACD,Y             ; C3A5
    STA $02                     ; C3A8
    LDA B12D_AB05,Y             ; C3AA
    STA $03                     ; C3AD
    LDA EVTDispX,Y              ; C3AF
    TAX                         ; C3B2
    LDA B12D_AB46,X             ; C3B3
    STA $04                     ; C3B6
    LDA B12D_AB4C,X             ; C3B8
    STA $05                     ; C3BB
    LDA B12D_AB52,X             ; C3BD
    STA $06                     ; C3C0
    LDA B12D_AB58,X             ; C3C2
    STA $07                     ; C3C5
    JSR QueueScreenBlock        ; C3C7
    RTS                         ; C3CA
LC3CB:
    LDA B12D_AACD,Y             ; C3CB
    STA $02                     ; C3CE
    LDA B12D_AB05,Y             ; C3D0
    STA $03                     ; C3D3
    LDA #$06                    ; C3D5
    STA $06                     ; C3D7
    LDA #$03                    ; C3D9
    STA $07                     ; C3DB
    LDX $0803                   ; C3DD
    LDA B12D_AB3D,X             ; C3E0
    STA $04                     ; C3E3
    LDA B12D_AB40,X             ; C3E5
    STA $05                     ; C3E8
    JSR QueueScreenBlock        ; C3EA
LC3ED:
    RTS                         ; C3ED
UpdatePieces:
; Start pauses (state 1); jump table on the held piece type $0810
    LDA PadPressed              ; C3EE
    AND #$10                    ; C3F0
    BEQ LC3F9                   ; C3F2
    LDA #$01                    ; C3F4
    STA $0801                   ; C3F6
LC3F9:
    LDA EVTAction               ; C3F9
    JSR JumpTableA              ; C3FC
    .word MoveHandCursor        ; C3FF
    .word MoveSelectedType1     ; C401
    .word MoveSelectedType2     ; C403
; data region $25C405-$25C40A (table): jump table of 6 words after JSR JumpTableA at $C3FC (bank 12E), entries 3,5 not taken in recorded play; their targets $C65B, $C837 decoded as code
    .word MoveSelectedType3     ; C405
    .word MoveSelectedType4     ; C407
    .word MoveSelectedType5     ; C409
    .byte $60
MoveHandCursor:
; type 0: the d-pad held moves the hand $0805/$0806 by 2; A PickPieceAtCursor; draws sprite 9
    LDA PadHeld                 ; C40C
    AND #$02                    ; C40E
    BEQ LC41B                   ; C410
    DEC $0805                   ; C412
    DEC $0805                   ; C415
    JMP LC445                   ; C418
LC41B:
    LDA PadHeld                 ; C41B
    AND #$08                    ; C41D
    BEQ LC42A                   ; C41F
    DEC $0806                   ; C421
    DEC $0806                   ; C424
    JMP LC445                   ; C427
LC42A:
    LDA PadHeld                 ; C42A
    AND #$01                    ; C42C
    BEQ LC439                   ; C42E
    INC $0805                   ; C430
    INC $0805                   ; C433
    JMP LC445                   ; C436
LC439:
    LDA PadHeld                 ; C439
    AND #$04                    ; C43B
    BEQ LC445                   ; C43D
    INC $0806                   ; C43F
    INC $0806                   ; C442
LC445:
    LDA PadPressed              ; C445
    AND #$80                    ; C447
    BEQ LC44E                   ; C449
    JSR PickPieceAtCursor       ; C44B
LC44E:
    LDA #$09                    ; C44E
    LDX $0805                   ; C450
    LDY $0806                   ; C453
    JSR DrawSpriteAt            ; C456
    RTS                         ; C459
MoveSelectedType1:
; type 1 (two cells across): Left/Right slide it into a free cell (12-frame slide, AddMove, sound $13); A drops it
    LDA $0816                   ; C45A
    BEQ LC462                   ; C45D
    JMP LC53E                   ; C45F
LC462:
    LDA PadPressed              ; C462
    AND #$02                    ; C464
    BEQ LC4AC                   ; C466
    LDA $0811                   ; C468
    SEC                         ; C46B
    SBC #$01                    ; C46C
    STA $08E0                   ; C46E
    TAY                         ; C471
    LDA $0860,Y                 ; C472
    BNE LC4AC                   ; C475
    LDY $0811                   ; C477
    LDA #$00                    ; C47A
    STA EVTDispX,Y              ; C47C
    DEY                         ; C47F
    LDA #$01                    ; C480
    STA EVTDispX,Y              ; C482
    STA $0860,Y                 ; C485
    LDA $0811                   ; C488
    CLC                         ; C48B
    ADC #$01                    ; C48C
    TAY                         ; C48E
    LDA #$00                    ; C48F
    STA $0860,Y                 ; C491
    LDA #$0C                    ; C494
    STA $0816                   ; C496
    DEC $0811                   ; C499
    LDA #$00                    ; C49C
    STA $0815                   ; C49E
    JSR AddMove                 ; C4A1
    LDA #$13                    ; C4A4
    STA $05CD                   ; C4A6
    JMP LC52E                   ; C4A9
LC4AC:
    LDA PadPressed              ; C4AC
    AND #$01                    ; C4AE
    BEQ LC4F6                   ; C4B0
    LDA $0811                   ; C4B2
    CLC                         ; C4B5
    ADC #$02                    ; C4B6
    STA $08E0                   ; C4B8
    TAY                         ; C4BB
    LDA $0860,Y                 ; C4BC
    BNE LC4F6                   ; C4BF
    LDY $0811                   ; C4C1
    LDA #$00                    ; C4C4
    STA EVTDispX,Y              ; C4C6
    STA $0860,Y                 ; C4C9
    INY                         ; C4CC
    LDA #$01                    ; C4CD
    STA EVTDispX,Y              ; C4CF
    LDA $0811                   ; C4D2
    CLC                         ; C4D5
    ADC #$02                    ; C4D6
    TAY                         ; C4D8
    LDA #$01                    ; C4D9
    STA $0860,Y                 ; C4DB
    LDA #$0C                    ; C4DE
    STA $0816                   ; C4E0
    INC $0811                   ; C4E3
    LDA #$02                    ; C4E6
    STA $0815                   ; C4E8
    JSR AddMove                 ; C4EB
    LDA #$13                    ; C4EE
    STA $05CD                   ; C4F0
    JMP LC52E                   ; C4F3
LC4F6:
    LDA PadPressed              ; C4F6
    AND #$80                    ; C4F8
    BEQ LC52E                   ; C4FA
    LDA #$12                    ; C4FC
    STA $05CD                   ; C4FE
    LDA #$00                    ; C501
    STA EVTAction               ; C503
    LDY $0811                   ; C506
    LDA B12D_AACD,Y             ; C509
    STA $02                     ; C50C
    LDA B12D_AB05,Y             ; C50E
    STA $03                     ; C511
    LDA #$06                    ; C513
    STA $06                     ; C515
    LDA #$03                    ; C517
    STA $07                     ; C519
    LDX $0803                   ; C51B
    LDA B12D_AB3D,X             ; C51E
    STA $04                     ; C521
    LDA B12D_AB40,X             ; C523
    STA $05                     ; C526
    JSR QueueScreenBlock        ; C528
    LDY $0811                   ; C52B
LC52E:
    LDX $0803                   ; C52E
    LDA B12D_AB43,X             ; C531
    LDX $0807                   ; C534
    LDY $0808                   ; C537
    JSR DrawSpriteAt            ; C53A
    RTS                         ; C53D
LC53E:
    DEC $0816                   ; C53E
    LDA $0815                   ; C541
    BNE LC555                   ; C544
    DEC $0807                   ; C546
    DEC $0807                   ; C549
    DEC $0805                   ; C54C
    DEC $0805                   ; C54F
    JMP LC561                   ; C552
LC555:
    INC $0807                   ; C555
    INC $0807                   ; C558
    INC $0805                   ; C55B
    INC $0805                   ; C55E
LC561:
    LDX $0803                   ; C561
    LDA B12D_AB43,X             ; C564
    LDX $0807                   ; C567
    LDY $0808                   ; C56A
    JSR DrawSpriteAt            ; C56D
    RTS                         ; C570
MoveSelectedType2:
; type 2 (two cells across): the same
    LDA $0816                   ; C571
    BEQ LC579                   ; C574
    JMP LC62C                   ; C576
LC579:
    LDA PadPressed              ; C579
    AND #$02                    ; C57B
    BEQ LC5C3                   ; C57D
    LDA $0811                   ; C57F
    SEC                         ; C582
    SBC #$01                    ; C583
    STA $08E0                   ; C585
    TAY                         ; C588
    LDA $0860,Y                 ; C589
    BNE LC5C3                   ; C58C
    LDY $0811                   ; C58E
    LDA #$00                    ; C591
    STA EVTDispX,Y              ; C593
    DEY                         ; C596
    LDA #$02                    ; C597
    STA EVTDispX,Y              ; C599
    STA $0860,Y                 ; C59C
    LDA $0811                   ; C59F
    CLC                         ; C5A2
    ADC #$01                    ; C5A3
    TAY                         ; C5A5
    LDA #$00                    ; C5A6
    STA $0860,Y                 ; C5A8
    LDA #$0C                    ; C5AB
    STA $0816                   ; C5AD
    DEC $0811                   ; C5B0
    LDA #$00                    ; C5B3
    STA $0815                   ; C5B5
    JSR AddMove                 ; C5B8
    LDA #$13                    ; C5BB
    STA $05CD                   ; C5BD
    JMP LC620                   ; C5C0
LC5C3:
    LDA PadPressed              ; C5C3
    AND #$01                    ; C5C5
    BEQ LC60D                   ; C5C7
    LDA $0811                   ; C5C9
    CLC                         ; C5CC
    ADC #$02                    ; C5CD
    STA $08E0                   ; C5CF
    TAY                         ; C5D2
    LDA $0860,Y                 ; C5D3
    BNE LC60D                   ; C5D6
    LDY $0811                   ; C5D8
    LDA #$00                    ; C5DB
    STA EVTDispX,Y              ; C5DD
    STA $0860,Y                 ; C5E0
    INY                         ; C5E3
    LDA #$02                    ; C5E4
    STA EVTDispX,Y              ; C5E6
    LDA $0811                   ; C5E9
    CLC                         ; C5EC
    ADC #$02                    ; C5ED
    TAY                         ; C5EF
    LDA #$02                    ; C5F0
    STA $0860,Y                 ; C5F2
    LDA #$0C                    ; C5F5
    STA $0816                   ; C5F7
    INC $0811                   ; C5FA
    LDA #$02                    ; C5FD
    STA $0815                   ; C5FF
    JSR AddMove                 ; C602
    LDA #$13                    ; C605
    STA $05CD                   ; C607
    JMP LC620                   ; C60A
LC60D:
    LDA PadPressed              ; C60D
    AND #$80                    ; C60F
    BEQ LC620                   ; C611
    LDA #$12                    ; C613
    STA $05CD                   ; C615
    LDA #$00                    ; C618
    STA EVTAction               ; C61A
    JSR DrawPieceAtAnchor       ; C61D
LC620:
    LDA #$0B                    ; C620
    LDX $0807                   ; C622
    LDY $0808                   ; C625
    JSR DrawSpriteAt            ; C628
    RTS                         ; C62B
LC62C:
    DEC $0816                   ; C62C
    LDA $0815                   ; C62F
    BNE LC643                   ; C632
    DEC $0807                   ; C634
    DEC $0807                   ; C637
    DEC $0805                   ; C63A
    DEC $0805                   ; C63D
    JMP LC64F                   ; C640
LC643:
    INC $0807                   ; C643
    INC $0807                   ; C646
    INC $0805                   ; C649
    INC $0805                   ; C64C
LC64F:
    LDA #$0B                    ; C64F
    LDX $0807                   ; C651
    LDY $0808                   ; C654
    JSR DrawSpriteAt            ; C657
    RTS                         ; C65A
MoveSelectedType3:
; type 3 (three cells across): Left/Right slide, A drops
    LDA $0816                   ; C65B
    BEQ LC663                   ; C65E
    JMP LC711                   ; C660
LC663:
    LDA PadPressed              ; C663
    AND #$02                    ; C665
    BEQ LC6B1                   ; C667
    LDA $0811                   ; C669
    SEC                         ; C66C
    SBC #$01                    ; C66D
    STA $08E0                   ; C66F
    LDY $08E0                   ; C672
    LDA $0860,Y                 ; C675
    BNE LC6B1                   ; C678
    LDA #$03                    ; C67A
    STA $0860,Y                 ; C67C
    STA EVTDispX,Y              ; C67F
    JSR DrawPieceSelected       ; C682
    LDY $0811                   ; C685
    LDA #$00                    ; C688
    STA EVTDispX,Y              ; C68A
    LDA $0811                   ; C68D
    CLC                         ; C690
    ADC #$02                    ; C691
    TAY                         ; C693
    LDA #$00                    ; C694
    STA $0860,Y                 ; C696
    LDA #$0C                    ; C699
    STA $0816                   ; C69B
    DEC $0811                   ; C69E
    LDA #$00                    ; C6A1
    STA $0815                   ; C6A3
    JSR AddMove                 ; C6A6
    LDA #$13                    ; C6A9
    STA $05CD                   ; C6AB
    JMP LC710                   ; C6AE
LC6B1:
    LDA PadPressed              ; C6B1
    AND #$01                    ; C6B3
    BEQ LC6FD                   ; C6B5
    LDA $0811                   ; C6B7
    CLC                         ; C6BA
    ADC #$03                    ; C6BB
    STA $08E0                   ; C6BD
    TAY                         ; C6C0
    LDA $0860,Y                 ; C6C1
    BNE LC6FD                   ; C6C4
    LDA #$03                    ; C6C6
    STA $0860,Y                 ; C6C8
    JSR DrawPieceSelected       ; C6CB
    LDY $0811                   ; C6CE
    LDA #$00                    ; C6D1
    STA $0860,Y                 ; C6D3
    STA EVTDispX,Y              ; C6D6
    LDA $0811                   ; C6D9
    CLC                         ; C6DC
    ADC #$01                    ; C6DD
    TAY                         ; C6DF
    LDA #$03                    ; C6E0
    STA EVTDispX,Y              ; C6E2
    LDA #$0C                    ; C6E5
    STA $0816                   ; C6E7
    INC $0811                   ; C6EA
    LDA #$02                    ; C6ED
    STA $0815                   ; C6EF
    JSR AddMove                 ; C6F2
    LDA #$13                    ; C6F5
    STA $05CD                   ; C6F7
    JMP LC710                   ; C6FA
LC6FD:
    LDA PadPressed              ; C6FD
    AND #$80                    ; C6FF
    BEQ LC710                   ; C701
    LDA #$12                    ; C703
    STA $05CD                   ; C705
    LDA #$00                    ; C708
    STA EVTAction               ; C70A
    JSR DrawPieceAtAnchor       ; C70D
LC710:
    RTS                         ; C710
LC711:
    DEC $0816                   ; C711
    LDA $0815                   ; C714
    BNE LC728                   ; C717
    DEC $0807                   ; C719
    DEC $0807                   ; C71C
    DEC $0805                   ; C71F
    DEC $0805                   ; C722
    JMP LC734                   ; C725
LC728:
    INC $0807                   ; C728
    INC $0807                   ; C72B
    INC $0805                   ; C72E
    INC $0805                   ; C731
LC734:
    LDA $0816                   ; C734
    BEQ LC745                   ; C737
    LDA #$00                    ; C739
    LDX $0807                   ; C73B
    LDY $0808                   ; C73E
    JSR DrawSpriteAt            ; C741
    RTS                         ; C744
LC745:
    JSR DrawLongPieceSelected   ; C745
    RTS                         ; C748
MoveSelectedType4:
; type 4 (two cells down): Up/Down slide, A drops
    LDA $0816                   ; C749
    BEQ LC751                   ; C74C
    JMP LC808                   ; C74E
LC751:
    LDA PadPressed              ; C751
    AND #$08                    ; C753
    BEQ LC79D                   ; C755
    LDA $0811                   ; C757
    SEC                         ; C75A
    SBC #$08                    ; C75B
    TAY                         ; C75D
    LDA $0860,Y                 ; C75E
    BNE LC79D                   ; C761
    LDA #$04                    ; C763
    STA $0860,Y                 ; C765
    STA EVTDispX,Y              ; C768
    LDY $0811                   ; C76B
    LDA #$00                    ; C76E
    STA EVTDispX,Y              ; C770
    LDA $0811                   ; C773
    CLC                         ; C776
    ADC #$08                    ; C777
    TAY                         ; C779
    LDA #$00                    ; C77A
    STA $0860,Y                 ; C77C
    LDA #$00                    ; C77F
    STA $0815                   ; C781
    LDA $0811                   ; C784
    SEC                         ; C787
    SBC #$08                    ; C788
    STA $0811                   ; C78A
    LDA #$0C                    ; C78D
    STA $0816                   ; C78F
    JSR AddMove                 ; C792
    LDA #$13                    ; C795
    STA $05CD                   ; C797
    JMP LC7FC                   ; C79A
LC79D:
    LDA PadPressed              ; C79D
    AND #$04                    ; C79F
    BEQ LC7E9                   ; C7A1
    LDA $0811                   ; C7A3
    CLC                         ; C7A6
    ADC #$10                    ; C7A7
    TAY                         ; C7A9
    LDA $0860,Y                 ; C7AA
    BNE LC7E9                   ; C7AD
    LDA #$04                    ; C7AF
    STA $0860,Y                 ; C7B1
    LDY $0811                   ; C7B4
    LDA #$00                    ; C7B7
    STA $0860,Y                 ; C7B9
    STA EVTDispX,Y              ; C7BC
    LDA $0811                   ; C7BF
    CLC                         ; C7C2
    ADC #$08                    ; C7C3
    TAY                         ; C7C5
    LDA #$04                    ; C7C6
    STA EVTDispX,Y              ; C7C8
    LDA #$0C                    ; C7CB
    STA $0816                   ; C7CD
    LDA $0811                   ; C7D0
    CLC                         ; C7D3
    ADC #$08                    ; C7D4
    STA $0811                   ; C7D6
    LDA #$02                    ; C7D9
    STA $0815                   ; C7DB
    JSR AddMove                 ; C7DE
    LDA #$13                    ; C7E1
    STA $05CD                   ; C7E3
    JMP LC7FC                   ; C7E6
LC7E9:
    LDA PadPressed              ; C7E9
    AND #$80                    ; C7EB
    BEQ LC7FC                   ; C7ED
    LDA #$12                    ; C7EF
    STA $05CD                   ; C7F1
    LDA #$00                    ; C7F4
    STA EVTAction               ; C7F6
    JSR DrawPieceAtAnchor       ; C7F9
LC7FC:
    LDA #$06                    ; C7FC
    LDX $0807                   ; C7FE
    LDY $0808                   ; C801
    JSR DrawSpriteAt            ; C804
    RTS                         ; C807
LC808:
    DEC $0816                   ; C808
    LDA $0815                   ; C80B
    BNE LC81F                   ; C80E
    DEC $0808                   ; C810
    DEC $0808                   ; C813
    DEC $0806                   ; C816
    DEC $0806                   ; C819
    JMP LC82B                   ; C81C
LC81F:
    INC $0808                   ; C81F
    INC $0808                   ; C822
    INC $0806                   ; C825
    INC $0806                   ; C828
LC82B:
    LDA #$06                    ; C82B
    LDX $0807                   ; C82D
    LDY $0808                   ; C830
    JSR DrawSpriteAt            ; C833
    RTS                         ; C836
MoveSelectedType5:
; type 5 (three cells down): Up/Down slide, A drops
    LDA $0816                   ; C837
    BEQ LC83F                   ; C83A
    JMP LC8F6                   ; C83C
LC83F:
    LDA PadPressed              ; C83F
    AND #$08                    ; C841
    BEQ LC88B                   ; C843
    LDA $0811                   ; C845
    SEC                         ; C848
    SBC #$08                    ; C849
    TAY                         ; C84B
    LDA $0860,Y                 ; C84C
    BNE LC88B                   ; C84F
    LDA #$05                    ; C851
    STA $0860,Y                 ; C853
    STA EVTDispX,Y              ; C856
    LDY $0811                   ; C859
    LDA #$00                    ; C85C
    STA EVTDispX,Y              ; C85E
    LDA $0811                   ; C861
    CLC                         ; C864
    ADC #$10                    ; C865
    TAY                         ; C867
    LDA #$00                    ; C868
    STA $0860,Y                 ; C86A
    LDA #$00                    ; C86D
    STA $0815                   ; C86F
    LDA #$0C                    ; C872
    STA $0816                   ; C874
    LDA $0811                   ; C877
    SEC                         ; C87A
    SBC #$08                    ; C87B
    STA $0811                   ; C87D
    JSR AddMove                 ; C880
    LDA #$13                    ; C883
    STA $05CD                   ; C885
    JMP LC8EA                   ; C888
LC88B:
    LDA PadPressed              ; C88B
    AND #$04                    ; C88D
    BEQ LC8D7                   ; C88F
    LDA $0811                   ; C891
    CLC                         ; C894
    ADC #$18                    ; C895
    TAY                         ; C897
    LDA $0860,Y                 ; C898
    BNE LC8D7                   ; C89B
    LDA #$05                    ; C89D
    STA $0860,Y                 ; C89F
    LDY $0811                   ; C8A2
    LDA #$00                    ; C8A5
    STA $0860,Y                 ; C8A7
    STA EVTDispX,Y              ; C8AA
    LDA $0811                   ; C8AD
    CLC                         ; C8B0
    ADC #$08                    ; C8B1
    TAY                         ; C8B3
    LDA #$05                    ; C8B4
    STA EVTDispX,Y              ; C8B6
    LDA #$02                    ; C8B9
    STA $0815                   ; C8BB
    LDA $0811                   ; C8BE
    CLC                         ; C8C1
    ADC #$08                    ; C8C2
    STA $0811                   ; C8C4
    LDA #$0C                    ; C8C7
    STA $0816                   ; C8C9
    JSR AddMove                 ; C8CC
    LDA #$13                    ; C8CF
    STA $05CD                   ; C8D1
    JMP LC8EA                   ; C8D4
LC8D7:
    LDA PadPressed              ; C8D7
    AND #$80                    ; C8D9
    BEQ LC8EA                   ; C8DB
    LDA #$12                    ; C8DD
    STA $05CD                   ; C8DF
    LDA #$00                    ; C8E2
    STA EVTAction               ; C8E4
    JSR DrawPieceAtAnchor       ; C8E7
LC8EA:
    LDA #$01                    ; C8EA
    LDX $0807                   ; C8EC
    LDY $0808                   ; C8EF
    JSR DrawSpriteAt            ; C8F2
    RTS                         ; C8F5
LC8F6:
    DEC $0816                   ; C8F6
    LDA $0815                   ; C8F9
    BNE LC90D                   ; C8FC
    DEC $0808                   ; C8FE
    DEC $0808                   ; C901
    DEC $0806                   ; C904
    DEC $0806                   ; C907
    JMP LC919                   ; C90A
LC90D:
    INC $0808                   ; C90D
    INC $0808                   ; C910
    INC $0806                   ; C913
    INC $0806                   ; C916
LC919:
    LDA #$01                    ; C919
    LDX $0807                   ; C91B
    LDY $0808                   ; C91E
    JSR DrawSpriteAt            ; C921
    RTS                         ; C924
LC925:
    RTS                         ; C925
PickPieceAtCursor:
; inside the floor: sound $12, cell = (X-$20)/24 + (Y-$18)/24*8 into $0812; the cell's type to $0810 and a jump table to its FindAnchor routine
    LDA $0805                   ; C926
    CMP #$38                    ; C929
    BCC LC925                   ; C92B
    LDA $0805                   ; C92D
    CMP #$C8                    ; C930
    BCS LC925                   ; C932
    LDA $0806                   ; C934
    CMP #$30                    ; C937
    BCC LC925                   ; C939
    LDA $0806                   ; C93B
    CMP #$C0                    ; C93E
    BCS LC925                   ; C940
    LDA $0805                   ; C942
    SEC                         ; C945
    SBC #$20                    ; C946
    STA $08E0                   ; C948
    LDA #$12                    ; C94B
    STA $05CD                   ; C94D
    JSR DivideBy24              ; C950
    TYA                         ; C953
    STA $0813                   ; C954
    LDA $0806                   ; C957
    SEC                         ; C95A
    SBC #$18                    ; C95B
    STA $08E0                   ; C95D
    JSR DivideBy24              ; C960
    TYA                         ; C963
    STA $0814                   ; C964
    ASL A                       ; C967
    ASL A                       ; C968
    ASL A                       ; C969
    CLC                         ; C96A
    ADC $0813                   ; C96B
    STA $0812                   ; C96E
    TAY                         ; C971
    LDA $0860,Y                 ; C972
    STA EVTAction               ; C975
    JSR JumpTableA              ; C978
    .word PickNothing           ; C97B
    .word PickPieceType1        ; C97D
    .word PickPieceType2        ; C97F
; data region $25C981-$25C986 (table): jump table of 6 words after JSR JumpTableA at $C978 (bank 12E), entries 3,5 not taken in recorded play; their targets $C990, $C998 decoded as code
    .word PickPieceType3        ; C981
    .word PickPieceType4        ; C983
    .word PickPieceType5        ; C985
PickNothing:
; empty cell
    RTS                         ; C987
PickPieceType1:
; FindAnchorType1
    JSR FindAnchorType1         ; C988
    RTS                         ; C98B
PickPieceType2:
; FindAnchorType2
    JSR FindAnchorType2         ; C98C
    RTS                         ; C98F
PickPieceType3:
; FindAnchorType3
    JSR FindAnchorType3         ; C990
    RTS                         ; C993
PickPieceType4:
; FindAnchorType4
    JSR FindAnchorType4         ; C994
    RTS                         ; C997
PickPieceType5:
; FindAnchorType5
    JSR FindAnchorType5         ; C998
    RTS                         ; C99B
    .byte $60
FindAnchorType1:
; first cell of the piece (the picked cell or the one to its left) into $0811, DrawPieceSelected, corner marker position $0807/$0808
    LDY $0812                   ; C99D
    LDA EVTDispX,Y              ; C9A0
    BEQ LC9AE                   ; C9A3
    LDA $0812                   ; C9A5
    STA $0811                   ; C9A8
    JMP LC9B7                   ; C9AB
LC9AE:
    LDA $0812                   ; C9AE
    SEC                         ; C9B1
    SBC #$01                    ; C9B2
    STA $0811                   ; C9B4
LC9B7:
    JSR DrawPieceSelected       ; C9B7
    LDA B12D_AB5E,Y             ; C9BA
    STA $0807                   ; C9BD
    LDA B12D_AB96,Y             ; C9C0
    STA $0808                   ; C9C3
    RTS                         ; C9C6
FindAnchorType2:
; the same for type 2
    LDY $0812                   ; C9C7
    LDA EVTDispX,Y              ; C9CA
    BEQ LC9D8                   ; C9CD
    LDA $0812                   ; C9CF
    STA $0811                   ; C9D2
    JMP LC9E1                   ; C9D5
LC9D8:
    LDA $0812                   ; C9D8
    SEC                         ; C9DB
    SBC #$01                    ; C9DC
    STA $0811                   ; C9DE
LC9E1:
    JSR DrawPieceSelected       ; C9E1
    LDA B12D_AB5E,Y             ; C9E4
    STA $0807                   ; C9E7
    LDA B12D_AB96,Y             ; C9EA
    STA $0808                   ; C9ED
    RTS                         ; C9F0
FindAnchorType3:
; the picked cell or one or two to its left into $0811, DrawLongPieceSelected
    LDY $0812                   ; C9F1
    LDA EVTDispX,Y              ; C9F4
    BEQ LCA02                   ; C9F7
    LDA $0812                   ; C9F9
    STA $0811                   ; C9FC
    JMP LCA25                   ; C9FF
LCA02:
    LDA $0812                   ; CA02
    SEC                         ; CA05
    SBC #$01                    ; CA06
    STA $08E0                   ; CA08
    LDY $08E0                   ; CA0B
    LDA EVTDispX,Y              ; CA0E
    BEQ LCA1C                   ; CA11
    LDA $08E0                   ; CA13
    STA $0811                   ; CA16
    JMP LCA25                   ; CA19
LCA1C:
    DEC $08E0                   ; CA1C
    LDA $08E0                   ; CA1F
    STA $0811                   ; CA22
LCA25:
    JSR DrawLongPieceSelected   ; CA25
    LDA B12D_ABCE,Y             ; CA28
    STA $0807                   ; CA2B
    LDA B12D_AB96,Y             ; CA2E
    STA $0808                   ; CA31
    RTS                         ; CA34
FindAnchorType4:
; the picked cell or the one above (-8) into $0811, DrawPieceSelected
    LDY $0812                   ; CA35
    LDA EVTDispX,Y              ; CA38
    BEQ LCA46                   ; CA3B
    LDA $0812                   ; CA3D
    STA $0811                   ; CA40
    JMP LCA4F                   ; CA43
LCA46:
    LDA $0812                   ; CA46
    SEC                         ; CA49
    SBC #$08                    ; CA4A
    STA $0811                   ; CA4C
LCA4F:
    JSR DrawPieceSelected       ; CA4F
    LDA B12D_AC06,Y             ; CA52
    STA $0807                   ; CA55
    LDA B12D_AC3E,Y             ; CA58
    STA $0808                   ; CA5B
    RTS                         ; CA5E
FindAnchorType5:
; the picked cell or one or two above into $0811, DrawPieceSelected
    LDY $0812                   ; CA5F
    LDA EVTDispX,Y              ; CA62
    BEQ LCA70                   ; CA65
    LDA $0812                   ; CA67
    STA $0811                   ; CA6A
    JMP LCA99                   ; CA6D
LCA70:
    LDA $0812                   ; CA70
    SEC                         ; CA73
    SBC #$08                    ; CA74
    STA $08E0                   ; CA76
    LDY $08E0                   ; CA79
    LDA EVTDispX,Y              ; CA7C
    BEQ LCA8A                   ; CA7F
    LDA $08E0                   ; CA81
    STA $0811                   ; CA84
    JMP LCA99                   ; CA87
LCA8A:
    LDA $0812                   ; CA8A
    SEC                         ; CA8D
    SBC #$10                    ; CA8E
    STA $08E0                   ; CA90
    LDA $08E0                   ; CA93
    STA $0811                   ; CA96
LCA99:
    JSR DrawPieceSelected       ; CA99
    LDA B12D_AC06,Y             ; CA9C
    STA $0807                   ; CA9F
    LDA B12D_AC76,Y             ; CAA2
    STA $0808                   ; CAA5
    RTS                         ; CAA8
DrawPieceAtAnchor:
; queues the normal tiles of the piece at cell $0811 (type tables at $AB46-$AB58, PPU addresses at $AACD/$AB05)
    LDY $0811                   ; CAA9
    LDA B12D_AACD,Y             ; CAAC
    STA $02                     ; CAAF
    LDA B12D_AB05,Y             ; CAB1
    STA $03                     ; CAB4
    LDA EVTDispX,Y              ; CAB6
    TAX                         ; CAB9
    LDA B12D_AB46,X             ; CABA
    STA $04                     ; CABD
    LDA B12D_AB4C,X             ; CABF
    STA $05                     ; CAC2
    LDA B12D_AB52,X             ; CAC4
    STA $06                     ; CAC7
    LDA B12D_AB58,X             ; CAC9
    STA $07                     ; CACC
    JSR QueueScreenBlock        ; CACE
    RTS                         ; CAD1
DrawPieceSelected:
; queues the picked-up tiles (screen offset $0660) of the piece at cell $0811
    LDY $0811                   ; CAD2
    LDA B12D_AACD,Y             ; CAD5
    STA $02                     ; CAD8
    LDA B12D_AB05,Y             ; CADA
    STA $03                     ; CADD
    LDA EVTDispX,Y              ; CADF
    TAX                         ; CAE2
    LDA #$60                    ; CAE3
    STA $04                     ; CAE5
    LDA #$06                    ; CAE7
    STA $05                     ; CAE9
    LDA B12D_AB52,X             ; CAEB
    STA $06                     ; CAEE
    LDA B12D_AB58,X             ; CAF0
    STA $07                     ; CAF3
    JSR QueueScreenBlock        ; CAF5
    RTS                         ; CAF8
DivideBy24:
; Y = $08E0 / 24, remainder left in $08E0
    LDY #$00                    ; CAF9
LCAFB:
    LDA $08E0                   ; CAFB
    CMP #$18                    ; CAFE
    BCC LCB0F                   ; CB00
    INY                         ; CB02
    LDA $08E0                   ; CB03
    SEC                         ; CB06
    SBC #$18                    ; CB07
    STA $08E0                   ; CB09
    JMP LCAFB                   ; CB0C
LCB0F:
    RTS                         ; CB0F
AddMove:
; MOVE counter: units $0809 + 1, tens $080A at 10; queues the digit tiles at PPU $00BD/$00BE
    INC $0809                   ; CB10
    LDA $0809                   ; CB13
    CMP #$0A                    ; CB16
    BNE LCB6F                   ; CB18
    LDA #$00                    ; CB1A
    STA $0809                   ; CB1C
    INC $080A                   ; CB1F
    LDA $080A                   ; CB22
    CMP #$0A                    ; CB25
    BNE LCB50                   ; CB27
    LDA #$00                    ; CB29
    STA $080A                   ; CB2B
    INC $080B                   ; CB2E
    LDY $080B                   ; CB31
    LDA B12D_ACAE,Y             ; CB34
    STA $04                     ; CB37
    LDA #$05                    ; CB39
    STA $05                     ; CB3B
    LDA #$BC                    ; CB3D
    STA $02                     ; CB3F
    LDA #$00                    ; CB41
    STA $03                     ; CB43
    LDA #$01                    ; CB45
    STA $06                     ; CB47
    LDA #$02                    ; CB49
    STA $07                     ; CB4B
    JSR QueueScreenBlock        ; CB4D
LCB50:
    LDY $080A                   ; CB50
    LDA B12D_ACAE,Y             ; CB53
    STA $04                     ; CB56
    LDA #$05                    ; CB58
    STA $05                     ; CB5A
    LDA #$BD                    ; CB5C
    STA $02                     ; CB5E
    LDA #$00                    ; CB60
    STA $03                     ; CB62
    LDA #$01                    ; CB64
    STA $06                     ; CB66
    LDA #$02                    ; CB68
    STA $07                     ; CB6A
    JSR QueueScreenBlock        ; CB6C
LCB6F:
    LDY $0809                   ; CB6F
    LDA B12D_ACAE,Y             ; CB72
    STA $04                     ; CB75
    LDA #$05                    ; CB77
    STA $05                     ; CB79
    LDA #$BE                    ; CB7B
    STA $02                     ; CB7D
    LDA #$00                    ; CB7F
    STA $03                     ; CB81
    LDA #$01                    ; CB83
    STA $06                     ; CB85
    LDA #$02                    ; CB87
    STA $07                     ; CB89
    JSR QueueScreenBlock        ; CB8B
    RTS                         ; CB8E
DrawLevelNumber:
; level $0802 + 1 in decimal digit tiles at PPU $00A2/$00A3
    LDA $0802                   ; CB8F
    CLC                         ; CB92
    ADC #$01                    ; CB93
    STA $08E0                   ; CB95
    CMP #$14                    ; CB98
    BCS LCBA6                   ; CB9A
    LDA $08E0                   ; CB9C
    CMP #$0A                    ; CB9F
    BCS LCBD0                   ; CBA1
    JMP LCBF7                   ; CBA3
LCBA6:
    LDY #$02                    ; CBA6
    LDA B12D_ACAE,Y             ; CBA8
    STA $04                     ; CBAB
    LDA #$05                    ; CBAD
    STA $05                     ; CBAF
    LDA #$A2                    ; CBB1
    STA $02                     ; CBB3
    LDA #$00                    ; CBB5
    STA $03                     ; CBB7
    LDA #$01                    ; CBB9
    STA $06                     ; CBBB
    LDA #$02                    ; CBBD
    STA $07                     ; CBBF
    JSR QueueScreenBlock        ; CBC1
    LDA $08E0                   ; CBC4
    SEC                         ; CBC7
    SBC #$14                    ; CBC8
    STA $08E0                   ; CBCA
    JMP LCBF7                   ; CBCD
LCBD0:
    LDY #$01                    ; CBD0
    LDA B12D_ACAE,Y             ; CBD2
    STA $04                     ; CBD5
    LDA #$05                    ; CBD7
    STA $05                     ; CBD9
    LDA #$A2                    ; CBDB
    STA $02                     ; CBDD
    LDA #$00                    ; CBDF
    STA $03                     ; CBE1
    LDA #$01                    ; CBE3
    STA $06                     ; CBE5
    LDA #$02                    ; CBE7
    STA $07                     ; CBE9
    JSR QueueScreenBlock        ; CBEB
    LDA $08E0                   ; CBEE
    SEC                         ; CBF1
    SBC #$0A                    ; CBF2
    STA $08E0                   ; CBF4
LCBF7:
    LDY $08E0                   ; CBF7
    LDA B12D_ACAE,Y             ; CBFA
    STA $04                     ; CBFD
    LDA #$05                    ; CBFF
    STA $05                     ; CC01
    LDA #$A3                    ; CC03
    STA $02                     ; CC05
    LDA #$00                    ; CC07
    STA $03                     ; CC09
    LDA #$01                    ; CC0B
    STA $06                     ; CC0D
    LDA #$02                    ; CC0F
    STA $07                     ; CC11
    JSR QueueScreenBlock        ; CC13
    RTS                         ; CC16
ShowLevelBanner:
; counts $0818 down; sprite $0A at $79/$70 and the level digits; DrawLevelNumber at $A0
    DEC $0818                   ; CC17
    LDA #$0A                    ; CC1A
    LDX #$79                    ; CC1C
    LDY #$70                    ; CC1E
    JSR DrawSpriteAt            ; CC20
    LDY $0802                   ; CC23
    LDA B12D_ACB8,Y             ; CC26
    LDX #$95                    ; CC29
    LDY #$70                    ; CC2B
    JSR DrawSpriteAt            ; CC2D
    LDA $0818                   ; CC30
    CMP #$A0                    ; CC33
    BNE LCC3A                   ; CC35
    JSR DrawLevelNumber         ; CC37
LCC3A:
    RTS                         ; CC3A
UpdateCryTimer:
; every 600 frames the time left $081A - 1; below 20 it redraws the bar tiles, at 8 changes its colour
    INC $0819                   ; CC3B
    LDA $0819                   ; CC3E
    CMP #$3C                    ; CC41
    BCC LCCB3                   ; CC43
    LDA #$00                    ; CC45
    STA $0819                   ; CC47
    INC $081B                   ; CC4A
    LDA $081B                   ; CC4D
    CMP #$0A                    ; CC50
    BCC LCCB3                   ; CC52
    LDA #$00                    ; CC54
    STA $081B                   ; CC56
    DEC $081A                   ; CC59
    LDA $081A                   ; CC5C
    CMP #$14                    ; CC5F
    BCS LCCB3                   ; CC61
    LDA $081A                   ; CC63
    CMP #$08                    ; CC66
    BNE LCC85                   ; CC68
    LDA #$0A                    ; CC6A
    STA $04                     ; CC6C
    LDA #$04                    ; CC6E
    STA $05                     ; CC70
    LDA #$C2                    ; CC72
    STA $02                     ; CC74
    LDA #$02                    ; CC76
    STA $03                     ; CC78
    LDA #$01                    ; CC7A
    STA $06                     ; CC7C
    LDA #$04                    ; CC7E
    STA $07                     ; CC80
    JSR QueueScreenBlock        ; CC82
LCC85:
    LDY $081A                   ; CC85
    LDA B12D_ACCD,Y             ; CC88
    STA $04                     ; CC8B
    LDA #$04                    ; CC8D
    STA $05                     ; CC8F
    LDA B12D_ACE1,Y             ; CC91
    STA $02                     ; CC94
    LDA B12D_ACF5,Y             ; CC96
    STA $03                     ; CC99
    LDA #$01                    ; CC9B
    STA $06                     ; CC9D
    STA $07                     ; CC9F
    JSR QueueScreenBlock        ; CCA1
    LDA $081A                   ; CCA4
    BNE LCCB3                   ; CCA7
    LDA #$03                    ; CCA9
    STA $0801                   ; CCAB
    LDA #$14                    ; CCAE
    STA $05CD                   ; CCB0
LCCB3:
    RTS                         ; CCB3
CheckBabyOut:
; level cleared (state 2) when cell $1F, the exit in the third row, is occupied
    LDY #$1F                    ; CCB4
    LDA $0860,Y                 ; CCB6
    BEQ LCCC0                   ; CCB9
    LDA #$02                    ; CCBB
    STA $0801                   ; CCBD
LCCC0:
    RTS                         ; CCC0
UpdateBabyPortrait:
; queues the baby's portrait (table $AD27) while time is 20 or more, the other one ($AD2A) when it reaches 8
    LDA $081A                   ; CCC1
    CMP #$14                    ; CCC4
    BCC LCCF4                   ; CCC6
    LDA $0820                   ; CCC8
    CMP $081A                   ; CCCB
    BEQ LCD26                   ; CCCE
    LDA $081A                   ; CCD0
    STA $0820                   ; CCD3
    LDY $0803                   ; CCD6
    LDA B12D_AD27,Y             ; CCD9
    STA $04                     ; CCDC
    LDA #$04                    ; CCDE
    STA $05                     ; CCE0
    LDA #$21                    ; CCE2
    STA $02                     ; CCE4
    LDA #$01                    ; CCE6
    STA $03                     ; CCE8
    LDA #$04                    ; CCEA
    STA $06                     ; CCEC
    STA $07                     ; CCEE
    JSR QueueScreenBlock        ; CCF0
    RTS                         ; CCF3
LCCF4:
    LDA $081A                   ; CCF4
    CMP #$08                    ; CCF7
    BNE LCD26                   ; CCF9
    LDA $0820                   ; CCFB
    CMP $081A                   ; CCFE
    BEQ LCD26                   ; CD01
    LDA $081A                   ; CD03
    STA $0820                   ; CD06
    LDY $0803                   ; CD09
    LDA B12D_AD2A,Y             ; CD0C
    STA $04                     ; CD0F
    LDA #$04                    ; CD11
    STA $05                     ; CD13
    LDA #$21                    ; CD15
    STA $02                     ; CD17
    LDA #$01                    ; CD19
    STA $03                     ; CD1B
    LDA #$04                    ; CD1D
    STA $06                     ; CD1F
    STA $07                     ; CD21
    JSR QueueScreenBlock        ; CD23
LCD26:
    RTS                         ; CD26
UpdateItemColumn:
; draws one held item per frame for the first five frames; then the item slot under the hand ($E0-$F0, by Y) to $0831 and HandleItemSlot
    LDA $0830                   ; CD27
    CMP #$05                    ; CD2A
    BCS LCD55                   ; CD2C
    LDY $0830                   ; CD2E
    LDA $0832,Y                 ; CD31
    BEQ LCD52                   ; CD34
    LDA B12D_AD30,Y             ; CD36
    STA $04                     ; CD39
    LDA #$04                    ; CD3B
    STA $05                     ; CD3D
    LDA B12D_AD35,Y             ; CD3F
    STA $02                     ; CD42
    LDA B12D_AD3A,Y             ; CD44
    STA $03                     ; CD47
    LDA #$02                    ; CD49
    STA $06                     ; CD4B
    STA $07                     ; CD4D
    JSR QueueScreenBlock        ; CD4F
LCD52:
    INC $0830                   ; CD52
LCD55:
    LDA $0805                   ; CD55
    CMP #$E0                    ; CD58
    BCC LCD7D                   ; CD5A
    LDA $0805                   ; CD5C
    CMP #$F1                    ; CD5F
    BCS LCD7D                   ; CD61
    LDA $0806                   ; CD63
    CMP #$48                    ; CD66
    BCC LCD7D                   ; CD68
    LDA $0806                   ; CD6A
    CMP #$58                    ; CD6D
    BCS LCD7A                   ; CD6F
    LDA #$00                    ; CD71
    STA $0831                   ; CD73
    JSR HandleItemSlot          ; CD76
    RTS                         ; CD79
LCD7A:
    JSR FindItemSlotAtCursor    ; CD7A
LCD7D:
    RTS                         ; CD7D
FindItemSlotAtCursor:
; slots 1-5 by the hand's Y ($0806): $0831 and HandleItemSlot
    LDA $0806                   ; CD7E
    CMP #$60                    ; CD81
    BCC LCD7D                   ; CD83
    LDA $0806                   ; CD85
    CMP #$70                    ; CD88
    BCS LCD95                   ; CD8A
    LDA #$01                    ; CD8C
    STA $0831                   ; CD8E
    JSR HandleItemSlot          ; CD91
    RTS                         ; CD94
LCD95:
    LDA $0806                   ; CD95
    CMP #$78                    ; CD98
    BCC LCD7D                   ; CD9A
    LDA $0806                   ; CD9C
    CMP #$88                    ; CD9F
    BCS LCDAC                   ; CDA1
    LDA #$02                    ; CDA3
    STA $0831                   ; CDA5
    JSR HandleItemSlot          ; CDA8
    RTS                         ; CDAB
LCDAC:
    LDA $0806                   ; CDAC
    CMP #$90                    ; CDAF
    BCC LCD7D                   ; CDB1
    LDA $0806                   ; CDB3
    CMP #$A0                    ; CDB6
    BCS LCDC3                   ; CDB8
    LDA #$03                    ; CDBA
    STA $0831                   ; CDBC
    JSR HandleItemSlot          ; CDBF
    RTS                         ; CDC2
LCDC3:
    LDA $0806                   ; CDC3
    CMP #$A9                    ; CDC6
    BCC LCD7D                   ; CDC8
    LDA $0806                   ; CDCA
    CMP #$B8                    ; CDCD
    BCS LCDDA                   ; CDCF
    LDA #$04                    ; CDD1
    STA $0831                   ; CDD3
    JSR HandleItemSlot          ; CDD6
    RTS                         ; CDD9
LCDDA:
    LDA $0806                   ; CDDA
    CMP #$C0                    ; CDDD
    BCC LCD7D                   ; CDDF
    LDA $0806                   ; CDE1
    CMP #$D0                    ; CDE4
    BCS LCD7D                   ; CDE6
    LDA #$05                    ; CDE8
    STA $0831                   ; CDEA
    JSR HandleItemSlot          ; CDED
    RTS                         ; CDF0
HandleItemSlot:
; jump table on the slot $0831
    LDA $0831                   ; CDF1
    JSR JumpTableA              ; CDF4
    .word HandleItemSlot0       ; CDF7
    .word HandleItemSlot1       ; CDF9
    .word HandleItemSlot2       ; CDFB
    .word HandleItemSlot3       ; CDFD
    .word HandleItemSlot4       ; CDFF
    .word HandleItemSlot5Entry  ; CE01
HandleItemSlot0:
; if held: highlight sprite $21 at $E8/$50; B adds the item's time (table $AD44 by baby) to $081A and RemoveItem
    LDY #$00                    ; CE03
    LDA $0832,Y                 ; CE05
    BEQ LCE31                   ; CE08
    LDA #$21                    ; CE0A
    LDX #$E8                    ; CE0C
    LDY #$50                    ; CE0E
    JSR DrawSpriteAt            ; CE10
    LDA PadPressed              ; CE13
    AND #$40                    ; CE15
    BEQ LCE31                   ; CE17
    LDA $081A                   ; CE19
    STA $08E3                   ; CE1C
    LDY $0803                   ; CE1F
    LDA B12D_AD44,Y             ; CE22
    CLC                         ; CE25
    ADC $081A                   ; CE26
    STA $081A                   ; CE29
    LDY #$00                    ; CE2C
    JSR RemoveItem              ; CE2E
LCE31:
    RTS                         ; CE31
HandleItemSlot1:
; if held: highlight sprite $22 at $E8/$68; the B handler is not decoded (never run)
    LDY #$01                    ; CE32
    LDA $0832,Y                 ; CE34
    BEQ LCE60                   ; CE37
    LDA #$22                    ; CE39
    LDX #$E8                    ; CE3B
    LDY #$68                    ; CE3D
    JSR DrawSpriteAt            ; CE3F
    LDA PadPressed              ; CE42
    AND #$40                    ; CE44
    BEQ LCE60                   ; CE46
    LDA $081A                   ; CE48
    STA $08E3                   ; CE4B
    LDY $0803                   ; CE4E
    LDA B12D_AD47,Y             ; CE51
    CLC                         ; CE54
    ADC $081A                   ; CE55
    STA $081A                   ; CE58
    LDY #$01                    ; CE5B
    JSR RemoveItem              ; CE5D
LCE60:
    RTS                         ; CE60
HandleItemSlot2:
; if held: highlight sprite $23 at $E8/$80; the B handler is not decoded (never run)
    LDY #$02                    ; CE61
    LDA $0832,Y                 ; CE63
    BEQ LCE8F                   ; CE66
    LDA #$23                    ; CE68
    LDX #$E8                    ; CE6A
    LDY #$80                    ; CE6C
    JSR DrawSpriteAt            ; CE6E
    LDA PadPressed              ; CE71
    AND #$40                    ; CE73
    BEQ LCE8F                   ; CE75
    LDA $081A                   ; CE77
    STA $08E3                   ; CE7A
    LDY $0803                   ; CE7D
    LDA B12D_AD4A,Y             ; CE80
    CLC                         ; CE83
    ADC $081A                   ; CE84
    STA $081A                   ; CE87
    LDY #$02                    ; CE8A
    JSR RemoveItem              ; CE8C
LCE8F:
    RTS                         ; CE8F
HandleItemSlot3:
; if held: highlight sprite $24 at $E8/$98; B adds the item's time ($AD4D) and RemoveItem
    LDY #$03                    ; CE90
    LDA $0832,Y                 ; CE92
    BEQ LCEBE                   ; CE95
    LDA #$24                    ; CE97
    LDX #$E8                    ; CE99
    LDY #$98                    ; CE9B
    JSR DrawSpriteAt            ; CE9D
    LDA PadPressed              ; CEA0
    AND #$40                    ; CEA2
    BEQ LCEBE                   ; CEA4
    LDA $081A                   ; CEA6
    STA $08E3                   ; CEA9
    LDY $0803                   ; CEAC
    LDA B12D_AD4D,Y             ; CEAF
    CLC                         ; CEB2
    ADC $081A                   ; CEB3
    STA $081A                   ; CEB6
    LDY #$03                    ; CEB9
    JSR RemoveItem              ; CEBB
LCEBE:
    RTS                         ; CEBE
HandleItemSlot4:
; if held: highlight sprite $25 at $E8/$B0; B adds the item's time ($AD50) and RemoveItem
    LDY #$04                    ; CEBF
    LDA $0832,Y                 ; CEC1
    BEQ LCEED                   ; CEC4
    LDA #$25                    ; CEC6
    LDX #$E8                    ; CEC8
    LDY #$B0                    ; CECA
    JSR DrawSpriteAt            ; CECC
    LDA PadPressed              ; CECF
    AND #$40                    ; CED1
    BEQ LCEED                   ; CED3
    LDA $081A                   ; CED5
    STA $08E3                   ; CED8
    LDY $0803                   ; CEDB
    LDA B12D_AD50,Y             ; CEDE
    CLC                         ; CEE1
    ADC $081A                   ; CEE2
    STA $081A                   ; CEE5
    LDY #$04                    ; CEE8
    JSR RemoveItem              ; CEEA
LCEED:
    RTS                         ; CEED
HandleItemSlot5Entry:
; HandleItemSlot5 in bank $12D
    JSR HandleItemSlot5         ; CEEE
    RTS                         ; CEF1
    .byte $60
DrawLongPieceSelected:
; queues the picked-up tiles (screen offset $0609, 9x3) of the piece at cell $0811
    LDY $0811                   ; CEF3
    LDA B12D_AACD,Y             ; CEF6
    STA $02                     ; CEF9
    LDA B12D_AB05,Y             ; CEFB
    STA $03                     ; CEFE
    LDA #$09                    ; CF00
    STA $04                     ; CF02
    LDA #$06                    ; CF04
    STA $05                     ; CF06
    LDA #$09                    ; CF08
    STA $06                     ; CF0A
    LDA #$03                    ; CF0C
    STA $07                     ; CF0E
    JSR QueueScreenBlock        ; CF10
    RTS                         ; CF13
    .incbin "baserom.bin", $25CF14, $10EC   ; never accessed in recorded play
