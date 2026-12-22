; Fungi -- bank $02D, file $05A000-$05BFFF, CPU $A000-$BFFF
; code 1169 bytes, CPU data 34, graphics 0, untouched 6989
.segment "BANK_02D"

; data region $05A000-$05A000 (unused): bank 02D $A000: bank ID byte, the bank's number in the game's numbering ($0D; the code maps this bank with LDA #$0D / STA AddrA000Bank at $CB1F); nothing reads it
    .byte $0D
QueueStageBlockPair:
; QueueScreenBlock and QueueScreenBlock_2 with offset $06E9/$06EA, PPU address $06C2/$06C3, size $06ED x $06EE; then EndFrame
    LDA StageBlockOffset        ; A001
    STA $04                     ; A004
    LDA StageBlockOffset+1      ; A006
    STA $05                     ; A009
    LDA BlockPpuAddr            ; A00B
    STA $02                     ; A00E
    LDA BlockPpuAddr+1          ; A010
    STA $03                     ; A013
    LDA StageBlockSize          ; A015
    STA $06                     ; A018
    LDA StageBlockSize+1        ; A01A
    STA $07                     ; A01D
    JSR QueueScreenBlock        ; A01F
    LDA StageBlockOffset        ; A022
    STA $04                     ; A025
    LDA StageBlockOffset+1      ; A027
    STA $05                     ; A02A
    LDA BlockPpuAddr            ; A02C
    STA $02                     ; A02F
    LDA BlockPpuAddr+1          ; A031
    STA $03                     ; A034
    LDA StageBlockSize          ; A036
    STA $06                     ; A039
    LDA StageBlockSize+1        ; A03B
    STA $07                     ; A03E
    JSR QueueScreenBlock_2      ; A040
    JSR EndFrame                ; A043
    RTS                         ; A046
SetCellType1:
; cell X = type 1, then GetCellTileOffset, GetCellScreenAddr, QueueCellBlock
    LDA #$01                    ; A047
    STA EVTType,X               ; A049
    JSR GetCellTileOffset       ; A04C
    JSR GetCellScreenAddr       ; A04F
    JSR QueueCellBlock          ; A052
    RTS                         ; A055
CopyLevelCells:
; copies $06D8 bytes of level $06D0's cell list (pointer table $C11A) to $0800
    LDA Level                   ; A056
    ASL A                       ; A059
    TAX                         ; A05A
    LDA LC11A,X                 ; A05B
    STA $06                     ; A05E
    LDA LC11A+1,X               ; A060
    STA $07                     ; A063
    LDY #$00                    ; A065
    LDX #$00                    ; A067
B02D_A069:
    LDA ($06),Y                 ; A069
    STA EVTType,X               ; A06B
    INX                         ; A06E
    INY                         ; A06F
    TXA                         ; A070
    CMP LevelCellCount          ; A071
    BNE B02D_A069               ; A074
    RTS                         ; A076
LoadAndDrawLevelCells:
; count $06D8 from $C138[level], CopyLevelCells, then draws every cell, one every other frame, skipping columns $0D-$0F of the first rows
    LDA Level                   ; A077
    TAX                         ; A07A
    LDA LC138,X                 ; A07B
    STA LevelCellCount          ; A07E
    JSR CopyLevelCells          ; A081
    LDX #$00                    ; A084
B02D_A086:
    TXA                         ; A086
    AND #$01                    ; A087
    BNE B02D_A08E               ; A089
    JSR EndFrame                ; A08B
B02D_A08E:
    TXA                         ; A08E
    CMP #$0D                    ; A08F
    BNE B02D_A099               ; A091
    LDA #$10                    ; A093
    TAX                         ; A095
    JMP B02D_A0AA               ; A096
B02D_A099:
    CMP #$1D                    ; A099
    BNE B02D_A0A3               ; A09B
    LDA #$20                    ; A09D
    TAX                         ; A09F
B02D_A0A0:
    JMP B02D_A0AA               ; A0A0
B02D_A0A3:
    CMP #$2D                    ; A0A3
    BNE B02D_A0AA               ; A0A5
    LDA #$30                    ; A0A7
    TAX                         ; A0A9
B02D_A0AA:
    LDA EVTType,X               ; A0AA
    JSR GetCellTileOffset       ; A0AD
    JSR GetCellScreenAddr       ; A0B0
    JSR QueueCellBlock          ; A0B3
    INX                         ; A0B6
    TXA                         ; A0B7
    CMP LevelCellCount          ; A0B8
    BNE B02D_A086               ; A0BB
    RTS                         ; A0BD
GetCellTileOffset:
; dispatches on cell X's type; each handler stores the screen-block offset in $06C4/$06C5
    LDA EVTType,X               ; A0BE
    AND #$0F                    ; A0C1
    JSR JumpTableA              ; A0C3
    .word ObjType0              ; A0C6
    .word ObjType1_F            ; A0C8
    .word ObjType2              ; A0CA
    .word ObjType3              ; A0CC
; data region $05A0CE-$05A0DD (table): bank 02D $A0C6: jump table of GetCellTileOffset ($A0BE), 16 words indexed by cell type AND #$0F
    .word ObjType4              ; A0CE
    .word ObjType5              ; A0D0
    .word ObjType6              ; A0D2
    .word ObjType7              ; A0D4
    .word ObjType8              ; A0D6
    .word ObjType9              ; A0D8
    .word ObjTypeA              ; A0DA
    .word ObjTypeB              ; A0DC
    .word ObjTypeC              ; A0DE
    .word ObjTypeD              ; A0E0
    .word ObjTypeE              ; A0E2
; data region $05A0E4-$05A0E5 (table): bank 02D $A0C6: jump table of GetCellTileOffset ($A0BE), 16 words indexed by cell type AND #$0F
    .word ObjType1_F            ; A0E4
ObjType0:
    LDA #$00                    ; A0E6
    STA BlockScreenOffset       ; A0E8
    LDA #$04                    ; A0EB
    STA BlockScreenOffset+1     ; A0ED
    RTS                         ; A0F0
ObjType1_F:
    LDA #$40                    ; A0F1
    STA BlockScreenOffset       ; A0F3
    LDA #$04                    ; A0F6
    STA BlockScreenOffset+1     ; A0F8
    RTS                         ; A0FB
ObjType2:
    LDA #$4E                    ; A0FC
    STA BlockScreenOffset       ; A0FE
    LDA #$04                    ; A101
    STA BlockScreenOffset+1     ; A103
    RTS                         ; A106
ObjType3:
    LDA #$02                    ; A107
    STA BlockScreenOffset       ; A109
    LDA #$04                    ; A10C
    STA BlockScreenOffset+1     ; A10E
    RTS                         ; A111
ObjType4:
    LDA #$42                    ; A112
    STA BlockScreenOffset       ; A114
    LDA #$04                    ; A117
    STA BlockScreenOffset+1     ; A119
    RTS                         ; A11C
ObjType5:
    LDA #$04                    ; A11D
    STA BlockScreenOffset       ; A11F
    LDA #$04                    ; A122
    STA BlockScreenOffset+1     ; A124
    RTS                         ; A127
ObjType6:
    LDA #$08                    ; A128
    STA BlockScreenOffset       ; A12A
    LDA #$04                    ; A12D
    STA BlockScreenOffset+1     ; A12F
    RTS                         ; A132
ObjType7:
    LDA #$06                    ; A133
    STA BlockScreenOffset       ; A135
    LDA #$04                    ; A138
    STA BlockScreenOffset+1     ; A13A
    RTS                         ; A13D
ObjType8:
    LDA #$46                    ; A13E
    STA BlockScreenOffset       ; A140
    LDA #$04                    ; A143
    STA BlockScreenOffset+1     ; A145
    RTS                         ; A148
ObjType9:
    LDA #$4A                    ; A149
    STA BlockScreenOffset       ; A14B
    LDA #$04                    ; A14E
    STA BlockScreenOffset+1     ; A150
    RTS                         ; A153
ObjTypeA:
    LDA #$48                    ; A154
    STA BlockScreenOffset       ; A156
    LDA #$04                    ; A159
    STA BlockScreenOffset+1     ; A15B
    RTS                         ; A15E
ObjTypeB:
    LDA #$44                    ; A15F
    STA BlockScreenOffset       ; A161
    LDA #$04                    ; A164
    STA BlockScreenOffset+1     ; A166
    RTS                         ; A169
ObjTypeC:
    LDA #$4C                    ; A16A
    STA BlockScreenOffset       ; A16C
    LDA #$04                    ; A16F
    STA BlockScreenOffset+1     ; A171
    RTS                         ; A174
ObjTypeD:
    LDA #$50                    ; A175
    STA BlockScreenOffset       ; A177
    LDA #$04                    ; A17A
    STA BlockScreenOffset+1     ; A17C
    RTS                         ; A17F
ObjTypeE:
    LDA #$C0                    ; A180
    STA BlockScreenOffset       ; A182
    LDA #$04                    ; A185
    STA BlockScreenOffset+1     ; A187
    RTS                         ; A18A
GetCellScreenAddr:
; cell X -> $06C2/$06C3 = $00C0 + row*$40 + column*2
    TXA                         ; A18B
    PHA                         ; A18C
    LDA #$C0                    ; A18D
    STA BlockPpuAddr            ; A18F
    LDA #$00                    ; A192
    STA BlockPpuAddr+1          ; A194
B02D_A197:
    TXA                         ; A197
    CMP #$10                    ; A198
    BCC B02D_A1B4               ; A19A
    SEC                         ; A19C
    SBC #$10                    ; A19D
    TAX                         ; A19F
    LDA BlockPpuAddr            ; A1A0
    CLC                         ; A1A3
    ADC #$40                    ; A1A4
    STA BlockPpuAddr            ; A1A6
    LDA BlockPpuAddr+1          ; A1A9
    ADC #$00                    ; A1AC
    STA BlockPpuAddr+1          ; A1AE
    JMP B02D_A197               ; A1B1
B02D_A1B4:
    TXA                         ; A1B4
    ASL A                       ; A1B5
    CLC                         ; A1B6
    ADC BlockPpuAddr            ; A1B7
    STA BlockPpuAddr            ; A1BA
    LDA BlockPpuAddr+1          ; A1BD
    ADC #$00                    ; A1C0
    STA BlockPpuAddr+1          ; A1C2
    PLA                         ; A1C5
    TAX                         ; A1C6
    RTS                         ; A1C7
QueueCellBlock:
; QueueScreenBlock and QueueScreenBlock_2, 2x2 tiles, offset $06C4/$06C5 to address $06C2/$06C3
    LDA BlockScreenOffset       ; A1C8
    STA $04                     ; A1CB
    LDA BlockScreenOffset+1     ; A1CD
    STA $05                     ; A1D0
    LDA BlockPpuAddr            ; A1D2
    STA $02                     ; A1D5
    LDA BlockPpuAddr+1          ; A1D7
    STA $03                     ; A1DA
    LDA #$02                    ; A1DC
    STA $06                     ; A1DE
    LDA #$02                    ; A1E0
    STA $07                     ; A1E2
    JSR QueueScreenBlock        ; A1E4
    LDA BlockScreenOffset       ; A1E7
    STA $04                     ; A1EA
    LDA BlockScreenOffset+1     ; A1EC
    STA $05                     ; A1EF
    LDA BlockPpuAddr            ; A1F1
    STA $02                     ; A1F4
    LDA BlockPpuAddr+1          ; A1F6
    STA $03                     ; A1F9
    LDA #$02                    ; A1FB
    STA $06                     ; A1FD
    LDA #$02                    ; A1FF
    STA $07                     ; A201
    JSR QueueScreenBlock_2      ; A203
    RTS                         ; A206
; data region $05A207-$05A207 (unused): bank 02D $A207: the opcode of LDA #$D8, first byte of the routine at $A207 that nothing calls (the next line holds the rest, to the RTS at $A240). Its only read flag is the dummy read after the RTS at $A206. The only bytes $07 $A2 in banks 020-02F are at $8109 in bank 02C, the operand of BEQ $8111 and the opcode of LDX #$00 inside ApplySoundMute, not a pointer
    .byte $A9
; data region $05A208-$05A240 (unused): bank 02D $A208-$A240: rest of a routine at $A207 that nothing calls: queues the same block twice ($04/$05 = $00D8, $02/$03 = $009A, $06 = 6, $07 = 4) with QueueScreenBlock ($E98D) and QueueScreenBlock_2 ($EA20), then EndFrame, RTS; no JSR/JMP, word or pair points to $A207
    .byte $D8,$85,$04,$A9,$00,$85,$05,$A9,$9A,$85,$02,$A9,$00,$85,$03,$A9
    .byte $06,$85,$06,$A9,$04,$85,$07,$20,$8D,$E9,$A9,$D8,$85,$04,$A9,$00
    .byte $85,$05,$A9,$9A,$85,$02,$A9,$00,$85,$03,$A9,$06,$85,$06,$A9,$04
    .byte $85,$07,$20,$20,$EA,$20,$BA,$E5,$60
ShowLevelClear:
; level done below level $0F: sound $12, time bonus (JSR $A515 counts the timer digits $06CB-$06CD into the score), then $30 frames of the score and sprite $30 at ($78,$27)
; data region $05A241-$05A270 (code): code that decoded code at $CC0D (bank 02D) branches, falls or calls into; not decoded by disasm.py; bank 02D is the only bank of the module placed at $A000-$BFFF
    LDA #$12                    ; A241
    STA SndRequest              ; A243
    JSR EndFrame                ; A246
    JSR AddTimeBonus            ; A249
    LDA #$30                    ; A24C
    STA LifeLostTimer           ; A24E
B02D_A251:
    JSR EndFrame                ; A251
    JSR JmpClrACTFun            ; A254
    LDA LifeLostTimer           ; A257
    CMP #$00                    ; A25A
    BEQ B02D_A270               ; A25C
    JSR DrawScore               ; A25E
    LDA #$30                    ; A261
    LDX #$78                    ; A263
    LDY #$27                    ; A265
    JSR DrawSpriteAt            ; A267
    DEC LifeLostTimer           ; A26A
    JMP B02D_A251               ; A26D
B02D_A270:
    RTS                         ; A270
ShowLifeLost:
; sound $10; for $30 frames draws the score and sprite $32 at ($78,$27)
    LDA #$10                    ; A271
    STA SndRequest              ; A273
    LDA #$30                    ; A276
    STA LifeLostTimer           ; A278
B02D_A27B:
    JSR EndFrame                ; A27B
    JSR JmpClrACTFun            ; A27E
    LDA LifeLostTimer           ; A281
    CMP #$00                    ; A284
    BEQ B02D_A29A               ; A286
    JSR DrawScore               ; A288
    LDA #$32                    ; A28B
    LDX #$78                    ; A28D
    LDY #$27                    ; A28F
    JSR DrawSpriteAt            ; A291
    DEC LifeLostTimer           ; A294
    JMP B02D_A27B               ; A297
B02D_A29A:
    RTS                         ; A29A
ShowAllLevelsClear:
; after level $0E: sound $15, time bonus ($A515), then the score and sprite $31 at ($78,$27) every frame until PadPressed bit 7 (A)
; data region $05A29B-$05A29B (code): bank 02D $A29B: the opcode of LDA #$15 at $A29B, the entry of the routine that JSR $A29B at $CC16 (decoded code in bank 02E) calls; the next line holds the rest. Its only read flag is the dummy read after the RTS at $A29A
    LDA #$15                    ; A29B
    STA SndRequest              ; A29D
    JSR EndFrame                ; A2A0
    JSR AddTimeBonus            ; A2A3
B02D_A2A6:
    JSR JmpBiosKeyFun           ; A2A6
    JSR EndFrame                ; A2A9
    JSR JmpClrACTFun            ; A2AC
    JSR DrawScore               ; A2AF
    LDA #$31                    ; A2B2
    LDX #$78                    ; A2B4
    LDY #$27                    ; A2B6
    JSR DrawSpriteAt            ; A2B8
    LDA PadPressed              ; A2BB
    AND #$80                    ; A2BD
    BEQ B02D_A2A6               ; A2BF
    RTS                         ; A2C1
ShowGameOver:
; sound $10; draws the score and sprite $2F at ($78,$27) every frame until A is pressed
    LDA #$10                    ; A2C2
    STA SndRequest              ; A2C4
B02D_A2C7:
    JSR JmpBiosKeyFun           ; A2C7
    JSR JmpClrACTFun            ; A2CA
    JSR DrawScore               ; A2CD
    LDA #$2F                    ; A2D0
    LDX #$78                    ; A2D2
    LDY #$27                    ; A2D4
    JSR DrawSpriteAt            ; A2D6
    LDA PadPressed              ; A2D9
    AND #$80                    ; A2DB
    BNE B02D_A2E5               ; A2DD
    JSR EndFrame                ; A2DF
    JMP B02D_A2C7               ; A2E2
B02D_A2E5:
    RTS                         ; A2E5
; data region $05A2E6-$05A304 (unused): bank 02D $A2E6-$A304: the start of the routine at $A2E6, which decodes as code from here (LDA $06C6 / CMP #$00 / BEQ $A2F0 / JMP $A38B / LDA #$18 / STA $06C6 / INC $06C7 / LDA $06C7 / AND #$01 / BNE $A307 / LDA #$0A / STA $06C4 / JMP opcode); the next line holds the rest. Its only caller is JSR $A2E6 at $CB6E in the title loop at $CB5B that never runs; no other operand or word in banks 020-02F gives $A2E6. The read flags on $A2E6 and $A304 are dummy reads (byte after the RTS at $A2E5; wrong-page read of the taken BCC $A404 at $A3F9)
    .byte $AD,$C6,$06,$C9,$00,$F0,$03,$4C,$8B,$A3,$A9,$18,$8D,$C6,$06,$EE
    .byte $C7,$06,$AD,$C7,$06,$29,$01,$D0,$08,$A9,$0A,$8D,$C4,$06,$4C
; data region $05A305-$05A38E (unused): bank 02D $A305-$A38E: rest of the routine at $A2E6 (when the counter $06C6 is 0 it reloads $18, flips $06C7 and queues two 6 x 2 blocks from $020A or $028A ($06C4) with QueueScreenBlock and QueueScreenBlock_2, with EndFrame between; DEC $06C6 / RTS at $A38B); its only caller is JSR $A2E6 at $CB6E in the title loop after the lone RTS of TitleScreenStub, which never runs
    .byte $0C,$A3,$A9,$8A,$8D,$C4,$06,$AD,$C4,$06,$85,$04,$A9,$02,$85,$05
    .byte $A9,$8A,$85,$02,$A9,$02,$85,$03,$A9,$06,$85,$06,$A9,$02,$85,$07
    .byte $20,$8D,$E9,$AD,$C4,$06,$85,$04,$A9,$02,$85,$05,$A9,$8A,$85,$02
    .byte $A9,$02,$85,$03,$A9,$06,$85,$06,$A9,$02,$85,$07,$20,$20,$EA,$20
    .byte $BA,$E5,$AD,$C4,$06,$18,$69,$06,$85,$04,$A9,$02,$85,$05,$A9,$8A
    .byte $18,$69,$06,$85,$02,$A9,$02,$85,$03,$A9,$06,$85,$06,$A9,$02,$85
    .byte $07,$20,$8D,$E9,$AD,$C4,$06,$18,$69,$06,$85,$04,$A9,$02,$85,$05
    .byte $A9,$8A,$18,$69,$06,$85,$02,$A9,$02,$85,$03,$A9,$06,$85,$06,$A9
    .byte $02,$85,$07,$20,$20,$EA,$CE,$C6,$06,$60
UpdateTimerDigits:
; draws the 3 timer digits $06CB-$06CD and counts them down once every $3C frames
    LDX TimerDigits             ; A38F
    LDA LC093,X                 ; A392
    LDX #$88                    ; A395
    LDY #$16                    ; A397
    JSR DrawSpriteAt            ; A399
    LDX TimerDigits+1           ; A39C
    LDA LC093,X                 ; A39F
    LDX #$80                    ; A3A2
    LDY #$16                    ; A3A4
    JSR DrawSpriteAt            ; A3A6
    LDX TimerDigits+2           ; A3A9
    LDA LC093,X                 ; A3AC
    LDX #$78                    ; A3AF
    LDY #$16                    ; A3B1
    JSR DrawSpriteAt            ; A3B3
    INC TimerFrames             ; A3B6
    LDA TimerFrames             ; A3B9
    CMP #$3C                    ; A3BC
    BNE B02D_A3E3               ; A3BE
    LDA #$00                    ; A3C0
    STA TimerFrames             ; A3C2
    DEC TimerDigits             ; A3C5
    BPL B02D_A3E3               ; A3C8
    LDA #$09                    ; A3CA
    STA TimerDigits             ; A3CC
    DEC TimerDigits+1           ; A3CF
    BPL B02D_A3E3               ; A3D2
    LDA #$09                    ; A3D4
    STA TimerDigits+1           ; A3D6
    DEC TimerDigits+2           ; A3D9
    BPL B02D_A3E3               ; A3DC
    LDA #$02                    ; A3DE
    STA LevelResult             ; A3E0
B02D_A3E3:
    RTS                         ; A3E3
DrawScore:
; carries the score digits $06DA-$06DD and draws them as 4 sprites at Y $1B
    LDA ScoreDigits             ; A3E4
    CMP #$0A                    ; A3E7
    BCC B02D_A3F4               ; A3E9
    SEC                         ; A3EB
    SBC #$0A                    ; A3EC
    INC ScoreDigits+1           ; A3EE
    STA ScoreDigits             ; A3F1
B02D_A3F4:
    LDA ScoreDigits+1           ; A3F4
    CMP #$0A                    ; A3F7
    BCC B02D_A404               ; A3F9
    SEC                         ; A3FB
    SBC #$0A                    ; A3FC
    INC ScoreDigits+2           ; A3FE
    STA ScoreDigits+1           ; A401
B02D_A404:
    LDA ScoreDigits+2           ; A404
    CMP #$0A                    ; A407
    BCC B02D_A414               ; A409
    SEC                         ; A40B
    SBC #$0A                    ; A40C
    INC ScoreDigits+3           ; A40E
    STA ScoreDigits+2           ; A411
B02D_A414:
    LDX ScoreDigits             ; A414
    LDA LC0A7,X                 ; A417
    LDX #$D0                    ; A41A
    LDY #$1B                    ; A41C
    JSR DrawSpriteAt            ; A41E
    LDX ScoreDigits+1           ; A421
    LDA LC0A7,X                 ; A424
    LDX #$C8                    ; A427
    LDY #$1B                    ; A429
    JSR DrawSpriteAt            ; A42B
    LDX ScoreDigits+2           ; A42E
    LDA LC0A7,X                 ; A431
    LDX #$C0                    ; A434
    LDY #$1B                    ; A436
    JSR DrawSpriteAt            ; A438
    LDX ScoreDigits+3           ; A43B
    LDA LC0A7,X                 ; A43E
    LDX #$B8                    ; A441
    LDY #$1B                    ; A443
    JSR DrawSpriteAt            ; A445
    RTS                         ; A448
DrawLifeIcons:
; queues one 2x2 stage block per life beyond the current one ($06C7 - 1), from screen offset $004A leftwards
    LDX Lives                   ; A449
    CPX #$00                    ; A44C
    BEQ B02D_A49C               ; A44E
    DEX                         ; A450
    LDA #$4A                    ; A451
    STA WorkIndex               ; A453
B02D_A456:
    CPX #$00                    ; A456
    BEQ B02D_A49C               ; A458
    LDA #$14                    ; A45A
    STA $04                     ; A45C
    LDA #$04                    ; A45E
    STA $05                     ; A460
    LDA WorkIndex               ; A462
    STA $02                     ; A465
    LDA #$00                    ; A467
    STA $03                     ; A469
    LDA #$02                    ; A46B
    STA $06                     ; A46D
    LDA #$02                    ; A46F
    STA $07                     ; A471
    JSR QueueScreenBlock        ; A473
    LDA #$14                    ; A476
    STA $04                     ; A478
    LDA #$04                    ; A47A
    STA $05                     ; A47C
    LDA WorkIndex               ; A47E
    STA $02                     ; A481
    LDA #$00                    ; A483
    STA $03                     ; A485
    LDA #$02                    ; A487
    STA $06                     ; A489
    LDA #$02                    ; A48B
    STA $07                     ; A48D
    JSR QueueScreenBlock_2      ; A48F
    DEX                         ; A492
    DEC WorkIndex               ; A493
    DEC WorkIndex               ; A496
    JMP B02D_A456               ; A499
B02D_A49C:
    RTS                         ; A49C
AwardLifeForThreeItems:
; while the type-8 cell count $06DE (TryEnterCell, $D73A) is 3 or more: takes 3 off it and, below 4 lives, adds a life ($06C7) and DrawLifeIcons
    LDA ItemCount               ; A49D
    CMP #$03                    ; A4A0
    BCC B02D_A4BA               ; A4A2
    DEC ItemCount               ; A4A4
    DEC ItemCount               ; A4A7
    DEC ItemCount               ; A4AA
    LDA Lives                   ; A4AD
    CMP #$04                    ; A4B0
    BCS B02D_A4BA               ; A4B2
    INC Lives                   ; A4B4
    JSR DrawLifeIcons           ; A4B7
B02D_A4BA:
    RTS                         ; A4BA
DrawLevelNumber:
; two digit sprites for level $06D0 + 1 at ($E0/$E8,$48)
    LDA #$00                    ; A4BB
    STA LevelTensDigit          ; A4BD
    LDX Level                   ; A4C0
    INX                         ; A4C3
    TXA                         ; A4C4
B02D_A4C5:
    CMP #$0A                    ; A4C5
    BMI B02D_A4D2               ; A4C7
    SEC                         ; A4C9
    SBC #$0A                    ; A4CA
    INC LevelTensDigit          ; A4CC
    JMP B02D_A4C5               ; A4CF
B02D_A4D2:
    STA LevelOnesDigit          ; A4D2
    LDX LevelOnesDigit          ; A4D5
    LDA LC09D,X                 ; A4D8
    LDX #$E8                    ; A4DB
    LDY #$48                    ; A4DD
    JSR DrawSpriteAt            ; A4DF
    LDX LevelTensDigit          ; A4E2
    LDA LC09D,X                 ; A4E5
    LDX #$E0                    ; A4E8
    LDY #$48                    ; A4EA
    JSR DrawSpriteAt            ; A4EC
    RTS                         ; A4EF
DrawPlayer:
; sprite $06D4 at $06D2/$06D3; once caught or hit ($06E7/$064D) it is drawn for 8 more frames only
    LDA PlayerCaught            ; A4F0
    CMP #$00                    ; A4F3
    BNE B02D_A4FE               ; A4F5
    LDA PlayerHitTimer          ; A4F7
    CMP #$00                    ; A4FA
    BEQ B02D_A508               ; A4FC
B02D_A4FE:
    LDA PlayerBlinkCount        ; A4FE
    CMP #$08                    ; A501
    BCS B02D_A514               ; A503
    INC PlayerBlinkCount        ; A505
B02D_A508:
    LDA PlayerFrame             ; A508
    LDX PlayerX                 ; A50B
    LDY PlayerY                 ; A50E
    JSR DrawSpriteAt            ; A511
B02D_A514:
    RTS                         ; A514
AddTimeBonus:
; counts the time left down to 000, one unit a frame: DrawScore, DrawTimerDigits, timer digits $06CB-$06CD - 1 with borrow (sound $15 at a borrow from the tens); the score ones digit $06DA is set to the old timer digit + 2 (not added), so only the carry in DrawScore raises the score
; data region $05A515-$05A515 (code): bank 02D $A515: the opcode of JSR $E5B4 at $A515, the entry of the routine called by JSR $A515 at $A249 (in the routine at $A241 that decoded code calls from $CC0D) and at $A2A3 (in the routine at $A29B, called from $CC16), and reached by JMP $A515 at $A569; the next line holds the rest. Its only read flag is the dummy read after the RTS at $A514
    JSR JmpClrACTFun            ; A515
    JSR DrawScore               ; A518
    JSR DrawTimerDigits         ; A51B
    LDA TimerDigits             ; A51E
    CMP #$01                    ; A521
    BCC B02D_A531               ; A523
    DEC TimerDigits             ; A525
    CLC                         ; A528
    ADC #$02                    ; A529
    STA ScoreDigits             ; A52B
    JMP B02D_A566               ; A52E
B02D_A531:
    LDA TimerDigits+1           ; A531
    CMP #$01                    ; A534
    BCC B02D_A54E               ; A536
    LDA #$15                    ; A538
    STA SndRequest              ; A53A
    DEC TimerDigits+1           ; A53D
    LDA #$09                    ; A540
    STA TimerDigits             ; A542
    CLC                         ; A545
    ADC #$02                    ; A546
    STA ScoreDigits             ; A548
    JMP B02D_A566               ; A54B
B02D_A54E:
    LDA TimerDigits+2           ; A54E
    CMP #$01                    ; A551
    BCC B02D_A56C               ; A553
    DEC TimerDigits+2           ; A555
    LDA #$09                    ; A558
    STA TimerDigits             ; A55A
    STA TimerDigits+1           ; A55D
    CLC                         ; A560
    ADC #$02                    ; A561
    STA ScoreDigits             ; A563
B02D_A566:
    JSR EndFrame                ; A566
    JMP AddTimeBonus            ; A569
B02D_A56C:
    RTS                         ; A56C
DrawTimerDigits:
; the three timer digits $06CB-$06CD as sprites (table $C093) at X $88/$80/$78, Y $16
    LDX TimerDigits             ; A56D
    LDA LC093,X                 ; A570
    LDX #$88                    ; A573
    LDY #$16                    ; A575
    JSR DrawSpriteAt            ; A577
    LDX TimerDigits+1           ; A57A
    LDA LC093,X                 ; A57D
    LDX #$80                    ; A580
    LDY #$16                    ; A582
    JSR DrawSpriteAt            ; A584
    LDX TimerDigits+2           ; A587
    LDA LC093,X                 ; A58A
    LDX #$78                    ; A58D
    LDY #$16                    ; A58F
    JSR DrawSpriteAt            ; A591
    RTS                         ; A594
    .incbin "baserom.bin", $05A595, $1A6B   ; 0% read by CPU
